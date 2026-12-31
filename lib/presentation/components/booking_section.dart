import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/asset_registry.dart';
import '../../core/config/brand_config.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/booking.dart';
import '../state/booking_controller.dart';
import 'calendar_widget.dart';

/// Interactive split-pane booking studio where clients customize a package,
/// pick an open date & time slot on the calendar, and submit their booking.
class BookingSection extends StatefulComponent {
  const BookingSection({
    required this.controller,
    required this.onOpenCms,
    this.resolveImageSrc,
    super.key,
  });

  final BookingController controller;
  final VoidCallback onOpenCms;
  final String Function(String assetKey)? resolveImageSrc;

  @override
  State<BookingSection> createState() => _BookingSectionState();
}

class _BookingSectionState extends State<BookingSection> {
  void _onStateChanged() => setState(() {});

  @override
  void initState() {
    super.initState();
    component.controller.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    component.controller.removeListener(_onStateChanged);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final controller = component.controller;
    final confirmed = controller.confirmedBooking;

    return section(id: 'booking', classes: 'section-block', [
      div(classes: 'container', [
        const div(classes: 'section-header', [
          span(classes: 'eyebrow', [Component.text('ONLINE BOOKING STUDIO')]),
          h2(classes: 'section-title', [Component.text('Reserve Your Session')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Choose your package, pick a live calendar slot, and share your creative vision. '
              'All prices are in Namibian Dollars (NAD) and sync live to the Photographer CMS.',
            ),
          ]),
        ]),
        if (confirmed != null)
          _buildConfirmationReceipt(confirmed)
        else
          div(classes: 'booking-layout', [
            div(classes: 'booking-steps-column', [
              _buildStepPackageAndAddOns(controller),
              _buildStepDateAndTime(controller),
              _buildStepClientDetails(controller),
            ]),
            _buildStickySummaryCard(controller),
          ]),
      ]),
    ]);
  }

  Component _buildStepPackageAndAddOns(BookingController controller) {
    final selectedPkg = controller.selectedPackage;
    return div(classes: 'booking-card', [
      const div(classes: 'booking-card__head', [
        div([
          span(classes: 'booking-step-num', [Component.text('STEP 01')]),
          h3(classes: 'booking-card__title', [Component.text('Package & Enhancements')]),
        ]),
      ]),
      div(classes: 'pkg-selector-grid', [
        for (final pkg in controller.visiblePackages)
          button(
            key: ValueKey('booking-pkg-${pkg.id}'),
            type: ButtonType.button,
            classes: 'pkg-pill ${pkg.id == selectedPkg.id ? 'pkg-pill--active' : ''}',
            onClick: () => controller.selectPackage(pkg),
            [
              span(classes: 'pkg-pill__name', [Component.text(pkg.title)]),
              span(classes: 'pkg-pill__price', [
                Component.text(
                  CurrencyFormatter.formatNad(controller.effectivePackagePriceCents(pkg)),
                ),
                if (controller.activeSpecialForPackage(pkg) != null)
                  span(classes: 'pkg-pill__tag', [
                    Component.text(
                      ' (${controller.activeSpecialForPackage(pkg)!.discountPercent}% off)',
                    ),
                  ]),
              ]),
              span(classes: 'pkg-pill__dur', [
                Component.text(
                  '${DateFormatter.formatDuration(pkg.durationMinutes)} · ${pkg.deliverableCount} photos',
                ),
              ]),
            ],
          ),
      ]),
      if (selectedPkg.addOns.isNotEmpty) ...[
        const div(classes: 'addons-label', [Component.text('Optional Studio Add-Ons (NAD)')]),
        div(classes: 'addons-list', [
          for (final addOn in selectedPkg.addOns)
            button(
              key: ValueKey('addon-toggle-${addOn.id}'),
              type: ButtonType.button,
              classes:
                  'addon-item ${controller.selectedAddOnIds.contains(addOn.id) ? 'addon-item--selected' : ''}',
              onClick: () => controller.toggleAddOn(addOn.id),
              [
                div(classes: 'addon-item__left', [
                  span(classes: 'addon-item__check', [
                    Component.text(controller.selectedAddOnIds.contains(addOn.id) ? '✓' : ''),
                  ]),
                  div([
                    div(classes: 'addon-item__title', [Component.text(addOn.title)]),
                    if (addOn.description.isNotEmpty)
                      div(classes: 'addon-item__desc', [Component.text(addOn.description)]),
                  ]),
                ]),
                span(classes: 'addon-item__price', [
                  Component.text('+${CurrencyFormatter.formatNad(addOn.priceCents)}'),
                ]),
              ],
            ),
        ]),
      ],
    ]);
  }

  Component _buildStepDateAndTime(BookingController controller) {
    final availability = controller.dayAvailability;

    return div(classes: 'booking-card', [
      const div(classes: 'booking-card__head', [
        div([
          span(classes: 'booking-step-num', [Component.text('STEP 02')]),
          h3(classes: 'booking-card__title', [Component.text('Select Date & Time')]),
        ]),
        span(classes: 'slots-panel__tz', [Component.text(BrandConfig.bookingTimezone)]),
      ]),
      div(classes: 'datetime-grid', [
        CalendarWidget(
          focusedMonth: controller.focusedMonth,
          selectedDate: controller.selectedDate,
          today: controller.today,
          isDateSelectable: (date) => controller.availabilityForDate(date).isStudioOpen,
          hasIndicator: (date) {
            final info = controller.availabilityForDate(date);
            return info.isStudioOpen && info.availableCount < info.slots.length;
          },
          onSelectDate: controller.selectDate,
          onPreviousMonth: controller.previousMonth,
          onNextMonth: controller.nextMonth,
          legendNote: 'Closed Sundays · Dot indicates partially booked day',
        ),
        div(classes: 'slots-panel', [
          div([
            div(classes: 'slots-panel__date', [
              Component.text(DateFormatter.formatLongDate(controller.selectedDate)),
            ]),
            div(classes: 'slots-panel__tz', [
              Component.text(
                '${availability.availableCount} of ${availability.slots.length} start times open · '
                '${DateFormatter.formatDuration(controller.selectedPackage.durationMinutes)} session',
              ),
            ]),
          ]),
          if (!availability.isStudioOpen)
            p(classes: 'form-error', [
              Component.text(availability.closedReason ?? 'Studio closed on this date.'),
            ])
          else
            div(classes: 'slots-grid', [
              for (final slot in availability.slots)
                button(
                  key: ValueKey('slot-${slot.label}'),
                  type: ButtonType.button,
                  disabled: !slot.isAvailable,
                  classes: [
                    'slot-btn',
                    if (controller.selectedTimeSlot == slot.label) 'slot-btn--selected',
                    if (!slot.isAvailable) 'slot-btn--booked',
                  ].join(' '),
                  onClick: slot.isAvailable ? () => controller.selectTimeSlot(slot.label) : null,
                  [
                    span([Component.text(slot.label)]),
                    span(classes: 'slot-btn__sub', [
                      Component.text(
                        !slot.isAvailable
                            ? 'Booked'
                            : controller.selectedTimeSlot == slot.label
                            ? '✓ Selected'
                            : 'Available',
                      ),
                    ]),
                  ],
                ),
            ]),
          if (controller.fieldErrors['timeSlot'] != null)
            p(classes: 'form-error', [Component.text(controller.fieldErrors['timeSlot']!)]),
        ]),
      ]),
    ]);
  }

  Component _buildStepClientDetails(BookingController controller) {
    final errors = controller.fieldErrors;

    return div(classes: 'booking-card', [
      const div(classes: 'booking-card__head', [
        div([
          span(classes: 'booking-step-num', [Component.text('STEP 03')]),
          h3(classes: 'booking-card__title', [Component.text('Your Details & Session Brief')]),
        ]),
      ]),
      div(classes: 'form-grid', [
        div(classes: 'form-field', [
          const label(htmlFor: 'client-name', classes: 'form-label', [
            Component.text('Full Name *'),
          ]),
          input<String>(
            id: 'client-name',
            type: InputType.text,
            classes: 'form-input',
            value: controller.clientName,
            attributes: const {
              'placeholder': 'e.g. Elena Thorne',
              'autocomplete': 'name',
            },
            onInput: controller.setClientName,
          ),
          if (errors['clientName'] != null)
            span(classes: 'form-error', [Component.text(errors['clientName']!)]),
        ]),
        div(classes: 'form-field', [
          const label(htmlFor: 'client-email', classes: 'form-label', [
            Component.text('Email Address *'),
          ]),
          input<String>(
            id: 'client-email',
            type: InputType.email,
            classes: 'form-input',
            value: controller.clientEmail,
            attributes: const {
              'placeholder': 'elena@domain.com',
              'autocomplete': 'email',
              'inputmode': 'email',
            },
            onInput: controller.setClientEmail,
          ),
          if (errors['clientEmail'] != null)
            span(classes: 'form-error', [Component.text(errors['clientEmail']!)]),
        ]),
        div(classes: 'form-field form-field--full', [
          const label(htmlFor: 'client-phone', classes: 'form-label', [
            Component.text('Phone / WhatsApp *'),
          ]),
          input<String>(
            id: 'client-phone',
            type: InputType.tel,
            classes: 'form-input',
            value: controller.clientPhone,
            attributes: const {
              'placeholder': '+264 81 234 5678',
              'autocomplete': 'tel',
              'inputmode': 'tel',
            },
            onInput: controller.setClientPhone,
          ),
          if (errors['clientPhone'] != null)
            span(classes: 'form-error', [Component.text(errors['clientPhone']!)]),
        ]),
        div(classes: 'form-field form-field--full', [
          const label(htmlFor: 'location-notes', classes: 'form-label', [
            Component.text('Preferred Location & Creative Vision (Optional)'),
          ]),
          textarea(
            id: 'location-notes',
            classes: 'form-input form-textarea',
            attributes: const {
              'placeholder':
                  'Tell us about your setting (Studio 4B loft, outdoors, golden hour) and mood...',
            },
            onInput: controller.setLocationNotes,
            [Component.text(controller.locationNotes)],
          ),
        ]),
      ]),
    ]);
  }

  Component _buildStickySummaryCard(BookingController controller) {
    final pkg = controller.selectedPackage;
    final asset = AssetRegistry.resolve(pkg.imageAssetKey);
    final thumbSrc = component.resolveImageSrc?.call(pkg.imageAssetKey) ?? asset.src;

    return aside(classes: 'summary-card', [
      div(classes: 'summary-card__preview', [
        img(src: thumbSrc, alt: asset.alt, classes: 'summary-card__thumb'),
        div([
          const span(classes: 'eyebrow', [Component.text('BOOKING SUMMARY · NAD')]),
          h3(styles: Styles(fontSize: 22.px), [Component.text(pkg.title)]),
        ]),
      ]),
      div(classes: 'summary-row', [
        const span([Component.text('Session Date')]),
        strong([Component.text(DateFormatter.formatShortDate(controller.selectedDate))]),
      ]),
      div(classes: 'summary-row', [
        const span([Component.text('Start Time')]),
        strong([Component.text(controller.selectedTimeSlot ?? 'Select a slot')]),
      ]),
      div(classes: 'summary-row', [
        const span([Component.text('Duration')]),
        strong([Component.text(DateFormatter.formatDuration(pkg.durationMinutes))]),
      ]),
      const div(classes: 'summary-divider', []),
      div(classes: 'summary-row', [
        span([Component.text(pkg.title)]),
        strong([Component.text(CurrencyFormatter.formatNad(pkg.priceCents))]),
      ]),
      if (controller.activeSpecialForPackage(pkg) != null)
        div(classes: 'summary-row summary-row--discount', [
          span([
            Component.text(
              'Special (${controller.activeSpecialForPackage(pkg)!.code} · '
              '${controller.activeSpecialForPackage(pkg)!.discountPercent}% off)',
            ),
          ]),
          strong([
            Component.text(
              '-${CurrencyFormatter.formatNad(pkg.priceCents - controller.selectedPackageEffectivePriceCents)}',
            ),
          ]),
        ]),
      for (final addOn in controller.selectedAddOns)
        div(classes: 'summary-row', [
          span([Component.text('+ ${addOn.title}')]),
          strong([Component.text(CurrencyFormatter.formatNad(addOn.priceCents))]),
        ]),
      const div(classes: 'summary-divider', []),
      div(classes: 'summary-total', [
        const span(styles: Styles(fontWeight: FontWeight.w600), [
          Component.text('Total Investment (NAD)'),
        ]),
        span(classes: 'summary-total__amount', [
          Component.text(CurrencyFormatter.formatNad(controller.totalPriceCents)),
        ]),
      ]),
      div(classes: 'summary-deposit', [
        span([
          Component.text(
            'Estimated ${controller.studioSettings.depositPercentage}% Studio Retainer',
          ),
        ]),
        strong([Component.text(CurrencyFormatter.formatNad(controller.depositCents))]),
      ]),
      button(
        key: const ValueKey('booking-submit-btn'),
        type: ButtonType.button,
        classes: 'btn btn--accent btn--full',
        onClick: controller.submitBooking,
        [const Component.text('Request Reservation')],
      ),
      const p(classes: 'summary-note', [
        Component.text('No charge today — NAD retainer invoice follows studio confirmation.'),
      ]),
    ]);
  }

  Component _buildConfirmationReceipt(Booking booking) {
    return div(classes: 'confirmation-card', [
      const div(classes: 'confirmation-badge', [
        Component.text('✓ Reservation Synced to Studio CMS'),
      ]),
      h3(
        styles: Styles(
          fontSize: 34.px,
          margin: Margin.only(bottom: 10.px),
        ),
        [
          const Component.text('Session Request Received'),
        ],
      ),
      p(classes: 'section-subtitle', [
        Component.text(
          'Thank you, ${booking.clientName}. Your booking request is now logged with '
          '${BrandConfig.studioName}. Our photographer will review your brief and send a confirmation.',
        ),
      ]),
      div(styles: Styles(margin: Margin.only(top: 16.px)), [
        span(classes: 'confirmation-ref', [Component.text('REF: ${booking.referenceCode}')]),
      ]),
      div(classes: 'confirmation-grid', [
        div([
          const div(classes: 'form-label', [Component.text('Package')]),
          strong([Component.text(booking.packageTitle)]),
        ]),
        div([
          const div(classes: 'form-label', [Component.text('Date & Time')]),
          strong([
            Component.text(
              '${DateFormatter.formatShortDate(booking.date)} at ${booking.timeSlotLabel}',
            ),
          ]),
        ]),
        div([
          const div(classes: 'form-label', [Component.text('Client')]),
          strong([Component.text(booking.clientName)]),
        ]),
        div([
          const div(classes: 'form-label', [Component.text('Estimated Total (NAD)')]),
          strong([Component.text(CurrencyFormatter.formatNad(booking.totalPriceCents))]),
        ]),
      ]),
      div(classes: 'confirmation-actions', [
        button(
          key: const ValueKey('confirmation-open-cms'),
          type: ButtonType.button,
          classes: 'btn btn--primary',
          onClick: component.onOpenCms,
          [const Component.text('Inspect Booking in Studio CMS')],
        ),
        button(
          key: const ValueKey('confirmation-new-booking'),
          type: ButtonType.button,
          classes: 'btn btn--outline',
          onClick: component.controller.startNewBooking,
          [const Component.text('Book Another Session')],
        ),
      ]),
    ]);
  }
}
