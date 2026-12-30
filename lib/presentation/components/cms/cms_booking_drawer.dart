import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../domain/entities/booking.dart';

/// Slide-over inspection drawer allowing the photographer to review a client's
/// full session brief, contact them in one tap, and update booking status.
class CmsBookingDrawer extends StatelessComponent {
  const CmsBookingDrawer({
    required this.booking,
    required this.onUpdateStatus,
    required this.onClose,
    super.key,
  });

  final Booking booking;
  final void Function(BookingStatus newStatus) onUpdateStatus;
  final VoidCallback onClose;

  @override
  Component build(BuildContext context) {
    final phoneDigits = booking.clientPhone.replaceAll(RegExp(r'\D'), '');

    return div(key: const ValueKey('cms-booking-drawer'), classes: 'drawer-backdrop', [
      aside(classes: 'drawer-panel', [
        div(
          styles: Styles(
            display: Display.flex,
            alignItems: AlignItems.start,
            justifyContent: JustifyContent.spaceBetween,
            gap: Gap.all(12.px),
          ),
          [
            div([
              const span(classes: 'eyebrow', [Component.text('BOOKING BRIEF')]),
              h3(
                styles: Styles(
                  fontSize: 28.px,
                  margin: Margin.only(top: 6.px),
                ),
                [
                  Component.text(booking.clientName),
                ],
              ),
              span(classes: 'confirmation-ref', styles: Styles(margin: Margin.only(top: 8.px)), [
                Component.text(booking.referenceCode),
              ]),
            ]),
            button(
              key: const ValueKey('drawer-close'),
              type: ButtonType.button,
              classes: 'btn btn--outline btn--sm',
              onClick: onClose,
              [const Component.text('✕')],
            ),
          ],
        ),
        div(
          styles: Styles(
            display: Display.flex,
            flexWrap: FlexWrap.wrap,
            alignItems: AlignItems.center,
            gap: Gap.all(8.px),
          ),
          [
            span(classes: 'status-badge status-badge--${booking.status.name}', [
              Component.text(booking.status.label),
            ]),
            a(
              href: 'https://wa.me/$phoneDigits',
              attributes: const {'target': '_blank', 'rel': 'noopener'},
              classes: 'cms-quick-contact',
              [const Component.text('WhatsApp')],
            ),
            a(
              href: 'tel:$phoneDigits',
              classes: 'cms-quick-contact',
              [const Component.text('Call')],
            ),
            a(
              href: 'mailto:${booking.clientEmail}',
              classes: 'cms-quick-contact',
              [const Component.text('Email')],
            ),
          ],
        ),
        div(
          styles: Styles(
            padding: Padding.all(18.px),
            radius: BorderRadius.circular(14.px),
            backgroundColor: const Color('#FAF7F2'),
            border: Border.all(
              style: BorderStyle.solid,
              color: const Color('#E3DACD'),
              width: 1.px,
            ),
            display: Display.flex,
            flexDirection: FlexDirection.column,
            gap: Gap.all(10.px),
          ),
          [
            _detailRow('Package', booking.packageTitle),
            _detailRow('Session Date', DateFormatter.formatLongDate(booking.date)),
            _detailRow(
              'Start & Duration',
              '${booking.timeSlotLabel} · ${DateFormatter.formatDuration(booking.durationMinutes)}',
            ),
            _detailRow(
              'Total (NAD)',
              CurrencyFormatter.formatNad(booking.totalPriceCents),
            ),
            _detailRow('Email', booking.clientEmail),
            _detailRow('Phone', booking.clientPhone),
          ],
        ),
        div([
          div(classes: 'form-label', styles: Styles(margin: Margin.only(bottom: 6.px)), [
            const Component.text('Client Creative & Location Notes'),
          ]),
          p(classes: 'section-subtitle', [
            Component.text(
              booking.locationNotes.isEmpty
                  ? 'No additional location notes provided.'
                  : booking.locationNotes,
            ),
          ]),
        ]),
        div(
          styles: Styles(
            margin: const Margin.only(top: Unit.auto),
            padding: Padding.only(top: 20.px),
            border: Border.only(
              top: BorderSide.solid(color: const Color('#E3DACD'), width: 1.px),
            ),
            display: Display.flex,
            flexDirection: FlexDirection.column,
            gap: Gap.all(10.px),
          ),
          [
            const div(classes: 'form-label', [Component.text('Workflow Actions')]),
            if (booking.status != BookingStatus.confirmed)
              button(
                key: const ValueKey('drawer-action-confirm'),
                type: ButtonType.button,
                classes: 'btn btn--accent btn--full',
                onClick: () => onUpdateStatus(BookingStatus.confirmed),
                [const Component.text('Confirm Booking')],
              ),
            if (booking.status != BookingStatus.completed)
              button(
                key: const ValueKey('drawer-action-complete'),
                type: ButtonType.button,
                classes: 'btn btn--primary btn--full',
                onClick: () => onUpdateStatus(BookingStatus.completed),
                [const Component.text('Mark Session Completed')],
              ),
            if (booking.status != BookingStatus.cancelled)
              button(
                key: const ValueKey('drawer-action-cancel'),
                type: ButtonType.button,
                classes: 'btn btn--outline btn--full',
                onClick: () => onUpdateStatus(BookingStatus.cancelled),
                [const Component.text('Cancel & Release Time Slot')],
              ),
          ],
        ),
      ]),
    ]);
  }

  Component _detailRow(String labelText, String value) {
    return div(
      styles: Styles(
        display: Display.flex,
        justifyContent: JustifyContent.spaceBetween,
        gap: Gap.all(12.px),
        fontSize: 13.5.px,
      ),
      [
        span(styles: const Styles(color: Color('#8A7F75')), [Component.text(labelText)]),
        strong(styles: const Styles(textAlign: TextAlign.right), [Component.text(value)]),
      ],
    );
  }
}
