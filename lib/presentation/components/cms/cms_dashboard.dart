import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../core/config/brand_config.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/entities/studio_special.dart';
import '../../state/cms_controller.dart';
import '../calendar_widget.dart';
import 'cms_booking_drawer.dart';
import 'cms_media_panel.dart';

/// Photographer's internal CMS dashboard for managing client bookings,
/// blocking unavailable dates, running discounts/specials, and studio controls.
class CmsDashboard extends StatefulComponent {
  const CmsDashboard({
    required this.controller,
    required this.onBackToSite,
    super.key,
  });

  final CmsController controller;
  final VoidCallback onBackToSite;

  @override
  State<CmsDashboard> createState() => _CmsDashboardState();
}

class _CmsDashboardState extends State<CmsDashboard> {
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
    final stats = controller.stats;
    final selectedBooking = controller.selectedBooking;

    return div(classes: 'cms-shell', [
      _buildSidebar(controller, stats),
      main_(classes: 'cms-main', [
        div(classes: 'cms-topbar', [
          const div([
            span(classes: 'eyebrow', [Component.text('PHOTOGRAPHER WORKSPACE · NAD')]),
            h1(classes: 'cms-page-title', [
              Component.text('Studio Overview'),
            ]),
          ]),
          button(
            key: const ValueKey('cms-back-to-site'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm cms-desktop-back',
            onClick: component.onBackToSite,
            [const Component.text('← Back to Customer Storefront')],
          ),
        ]),
        _buildStatsRow(stats),
        switch (controller.activeTab) {
          CmsTab.bookings => _buildBookingsPanel(controller),
          CmsTab.calendar => _buildCalendarAndBlackoutsPanel(controller),
          CmsTab.specials => _buildSpecialsPanel(controller),
          CmsTab.media => CmsMediaPanel(controller: controller),
          CmsTab.clients => _buildClientsPanel(controller),
          CmsTab.studio => _buildStudioControlsPanel(controller),
        },
      ]),
      if (selectedBooking != null)
        CmsBookingDrawer(
          booking: selectedBooking,
          onUpdateStatus: (status) => controller.updateStatus(selectedBooking.id, status),
          onClose: () => controller.selectBooking(null),
        ),
    ]);
  }

  Component _buildSidebar(CmsController controller, CmsStudioStats stats) {
    return aside(classes: 'cms-sidebar', [
      div([
        div(classes: 'cms-sidebar__brand', [
          const div([
            span(classes: 'cms-sidebar__sub', [Component.text('STUDIO CMS')]),
            div(classes: 'cms-sidebar__title', [Component.text(BrandConfig.studioName)]),
          ]),
          button(
            type: ButtonType.button,
            classes: 'cms-mobile-exit',
            onClick: component.onBackToSite,
            [const Component.text('← Site')],
          ),
        ]),
        nav(
          classes: 'cms-nav',
          attributes: const {'aria-label': 'CMS Navigation'},
          [
            for (final tab in CmsTab.values)
              button(
                key: ValueKey('cms-tab-${tab.name}'),
                type: ButtonType.button,
                classes: 'cms-nav-btn ${controller.activeTab == tab ? 'cms-nav-btn--active' : ''}',
                onClick: () => controller.setActiveTab(tab),
                [
                  span([Component.text(tab.label)]),
                  if (tab == CmsTab.bookings && stats.pendingCount > 0)
                    span(classes: 'cms-pill__badge', [Component.text('${stats.pendingCount}')]),
                  if (tab == CmsTab.specials && stats.activeSpecialsCount > 0)
                    span(classes: 'cms-pill__badge', [
                      Component.text('${stats.activeSpecialsCount}'),
                    ]),
                ],
              ),
          ],
        ),
      ]),
      div(
        classes: 'cms-sidebar__note',
        styles: Styles(
          padding: Padding.only(top: 20.px),
          border: Border.only(
            top: BorderSide.solid(color: const Color('#2A2521'), width: 1.px),
          ),
          fontSize: 12.px,
          color: const Color('#8A7F75'),
        ),
        [
          const p([Component.text('Live Storefront Sync')]),
          p(styles: Styles(margin: Margin.only(top: 4.px)), [
            const Component.text(
              'Discounts, blocked dates, and studio policies update the live site immediately.',
            ),
          ]),
        ],
      ),
    ]);
  }

  Component _buildStatsRow(CmsStudioStats stats) {
    return div(classes: 'cms-stats-grid', [
      _statCard('Bookings', '${stats.totalBookings}'),
      _statCard('Pending', '${stats.pendingCount}'),
      _statCard('Confirmed (NAD)', CurrencyFormatter.formatNad(stats.confirmedRevenueCents)),
      _statCard('Clients', '${stats.uniqueClientCount}'),
    ]);
  }

  Component _statCard(String labelText, String value) {
    return div(classes: 'cms-stat-card', [
      div(classes: 'cms-stat-label', [Component.text(labelText)]),
      div(classes: 'cms-stat-val', [Component.text(value)]),
    ]);
  }

  // ===========================================================================
  // TAB 1: BOOKINGS
  // ===========================================================================
  Component _buildBookingsPanel(CmsController controller) {
    final bookings = controller.filteredBookings;

    return section(classes: 'cms-panel cms-panel--bookings', [
      div(classes: 'cms-toolbar', [
        div(classes: 'filter-bar', styles: const Styles(margin: Margin.zero), [
          button(
            key: const ValueKey('cms-status-filter-all'),
            type: ButtonType.button,
            classes: 'filter-pill ${controller.statusFilter == null ? 'filter-pill--active' : ''}',
            onClick: () => controller.setStatusFilter(null),
            [const Component.text('All')],
          ),
          for (final status in BookingStatus.values)
            button(
              key: ValueKey('cms-status-filter-${status.name}'),
              type: ButtonType.button,
              classes:
                  'filter-pill ${controller.statusFilter == status ? 'filter-pill--active' : ''}',
              onClick: () => controller.setStatusFilter(status),
              [Component.text(status.label)],
            ),
        ]),
        input<String>(
          type: InputType.search,
          classes: 'cms-search',
          value: controller.searchQuery,
          attributes: const {'placeholder': 'Search client, package, or ref...'},
          onInput: controller.setSearchQuery,
        ),
      ]),
      if (bookings.isEmpty)
        p(
          classes: 'section-subtitle',
          styles: Styles(padding: Padding.symmetric(vertical: 28.px)),
          [
            const Component.text('No bookings match the current filter.'),
          ],
        )
      else
        div(classes: 'cms-table-wrap', [
          table(classes: 'cms-table', [
            const thead([
              tr([
                th([Component.text('Reference')]),
                th([Component.text('Client')]),
                th([Component.text('Package')]),
                th([Component.text('Date & Time')]),
                th([Component.text('Total (NAD)')]),
                th([Component.text('Status')]),
                th([Component.text('Action')]),
              ]),
            ]),
            tbody([
              for (final booking in bookings) _buildBookingRow(booking, controller),
            ]),
          ]),
        ]),
    ]);
  }

  Component _buildBookingRow(Booking booking, CmsController controller) {
    return tr(classes: 'cms-booking-row', [
      td(classes: 'cms-cell cms-cell--ref', [
        span(classes: 'confirmation-ref', [Component.text(booking.referenceCode)]),
      ]),
      td(classes: 'cms-cell cms-cell--client', [
        div(classes: 'cms-cell-stack', [
          div(classes: 'cms-client-name', [Component.text(booking.clientName)]),
          div(classes: 'cms-client-email', [Component.text(booking.clientEmail)]),
        ]),
      ]),
      td(
        classes: 'cms-cell cms-cell--package',
        attributes: const {'data-label': 'Package'},
        [
          span(classes: 'cms-cell-value', [Component.text(booking.packageTitle)]),
        ],
      ),
      td(
        classes: 'cms-cell cms-cell--session',
        attributes: const {'data-label': 'Session'},
        [
          div(classes: 'cms-cell-stack cms-cell-stack--right', [
            div(classes: 'cms-session-date', [
              Component.text(DateFormatter.formatShortDate(booking.date)),
            ]),
            div(classes: 'cms-session-meta', [
              Component.text(
                '${booking.timeSlotLabel} · ${DateFormatter.formatDuration(booking.durationMinutes)}',
              ),
            ]),
          ]),
        ],
      ),
      td(classes: 'cms-cell cms-cell--total', [
        strong(classes: 'cms-booking-total', [
          Component.text(CurrencyFormatter.formatNad(booking.totalPriceCents)),
        ]),
      ]),
      td(classes: 'cms-cell cms-cell--status', [
        span(classes: 'status-badge status-badge--${booking.status.name}', [
          Component.text(booking.status.label),
        ]),
      ]),
      td(classes: 'cms-cell cms-cell--action', [
        button(
          key: ValueKey('cms-inspect-${booking.id}'),
          type: ButtonType.button,
          classes: 'btn btn--primary btn--sm cms-inspect-btn',
          onClick: () => controller.selectBooking(booking.id),
          [const Component.text('Inspect Brief →')],
        ),
      ]),
    ]);
  }

  // ===========================================================================
  // TAB 2: AVAILABILITY & BLACKOUT DATES
  // ===========================================================================
  Component _buildCalendarAndBlackoutsPanel(CmsController controller) {
    final dayBookings = controller.bookingsOnDate(controller.selectedCalendarDate);
    final blocked = controller.selectedBlockedDate;
    final isClosedWeekday = controller.settings.closedWeekdays.contains(
      controller.selectedCalendarDate.weekday,
    );

    const weekdays = [
      (day: DateTime.monday, short: 'Mon'),
      (day: DateTime.tuesday, short: 'Tue'),
      (day: DateTime.wednesday, short: 'Wed'),
      (day: DateTime.thursday, short: 'Thu'),
      (day: DateTime.friday, short: 'Fri'),
      (day: DateTime.saturday, short: 'Sat'),
      (day: DateTime.sunday, short: 'Sun'),
    ];

    return div(classes: 'cms-stack', [
      section(classes: 'cms-panel', [
        div(classes: 'cms-calendar-split', [
          CalendarWidget(
            focusedMonth: controller.focusedMonth,
            selectedDate: controller.selectedCalendarDate,
            today: DateFormatter.dateOnly(DateTime.now()),
            isDateSelectable: (_) => true,
            hasIndicator: (date) =>
                controller.bookingsOnDate(date).isNotEmpty || controller.isDateBlocked(date),
            onSelectDate: controller.selectCalendarDate,
            onPreviousMonth: controller.previousMonth,
            onNextMonth: controller.nextMonth,
            legendNote: 'Tap any date to block availability or view shoots',
          ),
          div(classes: 'cms-stack', [
            // Date availability / blackout card
            div(classes: 'cms-subcard', [
              div(
                styles: const Styles(
                  display: Display.flex,
                  justifyContent: JustifyContent.spaceBetween,
                  alignItems: AlignItems.center,
                  flexWrap: FlexWrap.wrap,
                ),
                [
                  div([
                    const span(classes: 'eyebrow', [Component.text('DATE AVAILABILITY')]),
                    h3(
                      styles: Styles(
                        fontSize: 22.px,
                        margin: Margin.only(top: 4.px),
                      ),
                      [
                        Component.text(
                          DateFormatter.formatLongDate(controller.selectedCalendarDate),
                        ),
                      ],
                    ),
                  ]),
                  span(
                    classes:
                        'status-badge ${blocked != null || isClosedWeekday ? 'status-badge--cancelled' : 'status-badge--confirmed'}',
                    [
                      Component.text(
                        blocked != null
                            ? 'Blocked Off'
                            : isClosedWeekday
                            ? 'Recurring Closed Day'
                            : 'Open on Site',
                      ),
                    ],
                  ),
                ],
              ),
              if (!isClosedWeekday) ...[
                div(classes: 'form-field', [
                  const label(htmlFor: 'cms-block-reason', classes: 'form-label', [
                    Component.text('Unavailable Reason (Shown on Calendar)'),
                  ]),
                  input<String>(
                    id: 'cms-block-reason',
                    type: InputType.text,
                    classes: 'form-input',
                    value: controller.blockReason,
                    attributes: const {
                      'placeholder': 'e.g. Destination shoot, personal leave, studio maintenance',
                    },
                    onInput: controller.setBlockReason,
                  ),
                ]),
                button(
                  key: const ValueKey('cms-toggle-block-date'),
                  type: ButtonType.button,
                  classes: 'btn ${blocked != null ? 'btn--outline' : 'btn--accent'} btn--full',
                  onClick: controller.toggleBlockSelectedDate,
                  [
                    Component.text(
                      blocked != null
                          ? 'Reopen Date for Customer Bookings'
                          : 'Block Date as Unavailable',
                    ),
                  ],
                ),
              ],
            ]),

            // Daily Shoot Agenda
            div(classes: 'cms-subcard', [
              const span(classes: 'eyebrow', [Component.text('DAILY SHOOT AGENDA')]),
              h3(
                styles: Styles(
                  fontSize: 22.px,
                  margin: Margin.only(top: 4.px),
                ),
                [
                  const Component.text('Daily Shoot Agenda'),
                ],
              ),
              if (dayBookings.isEmpty)
                const p(classes: 'section-subtitle', [
                  Component.text('No client sessions scheduled for this date.'),
                ])
              else
                div(classes: 'cms-stack-sm', [
                  for (final booking in dayBookings)
                    div(classes: 'cms-client-card', [
                      div(
                        styles: const Styles(
                          display: Display.flex,
                          justifyContent: JustifyContent.spaceBetween,
                          alignItems: AlignItems.center,
                        ),
                        [
                          strong([
                            Component.text('${booking.timeSlotLabel} · ${booking.clientName}'),
                          ]),
                          span(classes: 'status-badge status-badge--${booking.status.name}', [
                            Component.text(booking.status.label),
                          ]),
                        ],
                      ),
                      span(styles: Styles(fontSize: 13.px, color: const Color('#5C534B')), [
                        Component.text(
                          '${booking.packageTitle} (${DateFormatter.formatDuration(booking.durationMinutes)})',
                        ),
                      ]),
                      button(
                        type: ButtonType.button,
                        classes: 'btn btn--outline btn--sm',
                        onClick: () => controller.selectBooking(booking.id),
                        [const Component.text('Open Brief')],
                      ),
                    ]),
                ]),
            ]),
          ]),
        ]),
      ]),

      // Blocked Dates List + Recurring Off-Days
      div(classes: 'cms-two-col', [
        section(classes: 'cms-panel', [
          const span(classes: 'eyebrow', [Component.text('PHOTOGRAPHER BLACKOUTS')]),
          h3(
            styles: Styles(
              fontSize: 24.px,
              margin: Margin.only(top: 4.px, bottom: 14.px),
            ),
            [
              Component.text('Blocked Dates (${controller.blockedDates.length})'),
            ],
          ),
          if (controller.blockedDates.isEmpty)
            const p(classes: 'section-subtitle', [
              Component.text('No manual blackout dates set. Tap any date above to block it.'),
            ])
          else
            div(classes: 'cms-stack-sm', [
              for (final item in controller.blockedDates)
                div(classes: 'cms-list-row', [
                  div([
                    strong([Component.text(DateFormatter.formatShortDate(item.date))]),
                    div(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
                      Component.text(item.reason),
                    ]),
                  ]),
                  button(
                    type: ButtonType.button,
                    classes: 'btn btn--outline btn--sm',
                    onClick: () => controller.unblockDate(item.date),
                    [const Component.text('Unblock')],
                  ),
                ]),
            ]),
        ]),
        section(classes: 'cms-panel', [
          const span(classes: 'eyebrow', [Component.text('RECURRING STUDIO HOURS')]),
          h3(
            styles: Styles(
              fontSize: 24.px,
              margin: Margin.only(top: 4.px, bottom: 8.px),
            ),
            [
              const Component.text('Weekly Days Off'),
            ],
          ),
          p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 16.px)), [
            const Component.text(
              'Tap days to mark them closed every week on the customer booking calendar.',
            ),
          ]),
          div(classes: 'cms-chip-grid', [
            for (final wd in weekdays)
              button(
                type: ButtonType.button,
                classes:
                    'cms-chip ${controller.settings.closedWeekdays.contains(wd.day) ? 'cms-chip--closed' : ''}',
                onClick: () => controller.toggleClosedWeekday(wd.day),
                [
                  Component.text(
                    '${wd.short} · ${controller.settings.closedWeekdays.contains(wd.day) ? 'Closed' : 'Open'}',
                  ),
                ],
              ),
          ]),
        ]),
      ]),
    ]);
  }

  // ===========================================================================
  // TAB 3: DISCOUNTS & SPECIALS
  // ===========================================================================
  Component _buildSpecialsPanel(CmsController controller) {
    const discountPresets = [10, 15, 20, 25, 30];

    return div(classes: 'cms-two-col', [
      // Create new special card
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('PROMOTIONS & OFFERS')]),
        h3(
          styles: Styles(
            fontSize: 26.px,
            margin: Margin.only(top: 4.px, bottom: 6.px),
          ),
          [
            const Component.text('Discounts & Specials'),
          ],
        ),
        p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 18.px)), [
          const Component.text(
            'Publish seasonal discounts or promo specials that update NAD prices and display an announcement banner on the live storefront.',
          ),
        ]),
        div(classes: 'cms-stack-sm', [
          div(classes: 'form-field', [
            const label(htmlFor: 'special-title', classes: 'form-label', [
              Component.text('Special Headline'),
            ]),
            input<String>(
              id: 'special-title',
              type: InputType.text,
              classes: 'form-input',
              value: controller.newSpecialTitle,
              attributes: const {'placeholder': 'e.g. Winter Golden Hour Special'},
              onInput: controller.setNewSpecialTitle,
            ),
          ]),
          div(classes: 'form-grid', [
            div(classes: 'form-field', [
              const label(htmlFor: 'special-code', classes: 'form-label', [
                Component.text('Promo Code'),
              ]),
              input<String>(
                id: 'special-code',
                type: InputType.text,
                classes: 'form-input',
                value: controller.newSpecialCode,
                attributes: const {'placeholder': 'e.g. GOLDEN15'},
                onInput: controller.setNewSpecialCode,
              ),
            ]),
            div(classes: 'form-field', [
              const label(htmlFor: 'special-valid', classes: 'form-label', [
                Component.text('Validity Note'),
              ]),
              input<String>(
                id: 'special-valid',
                type: InputType.text,
                classes: 'form-input',
                value: controller.newSpecialValidUntil,
                attributes: const {'placeholder': 'Valid through Jan 31'},
                onInput: controller.setNewSpecialValidUntil,
              ),
            ]),
          ]),
          div(classes: 'form-field', [
            const span(classes: 'form-label', [Component.text('Discount Percentage')]),
            div(classes: 'cms-chip-grid', [
              for (final pct in discountPresets)
                button(
                  type: ButtonType.button,
                  classes:
                      'cms-chip ${controller.newSpecialPercent == pct ? 'cms-chip--active' : ''}',
                  onClick: () => controller.setNewSpecialPercent(pct),
                  [Component.text('$pct% Off')],
                ),
            ]),
          ]),
          div(classes: 'form-field', [
            const span(classes: 'form-label', [Component.text('Applies To')]),
            div(classes: 'cms-chip-grid', [
              button(
                type: ButtonType.button,
                classes:
                    'cms-chip ${controller.newSpecialTargetPackageId == null ? 'cms-chip--active' : ''}',
                onClick: () => controller.setNewSpecialTargetPackageId(null),
                [const Component.text('All Packages')],
              ),
              for (final pkg in controller.packages)
                button(
                  type: ButtonType.button,
                  classes:
                      'cms-chip ${controller.newSpecialTargetPackageId == pkg.id ? 'cms-chip--active' : ''}',
                  onClick: () => controller.setNewSpecialTargetPackageId(pkg.id),
                  [Component.text(pkg.title)],
                ),
            ]),
          ]),
          button(
            key: const ValueKey('cms-add-special-btn'),
            type: ButtonType.button,
            classes: 'btn btn--accent btn--full',
            onClick: controller.addSpecial,
            [const Component.text('Publish Special to Storefront')],
          ),
        ]),
      ]),

      // Existing specials list
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('ACTIVE & PAUSED CAMPAIGNS')]),
        h3(
          styles: Styles(
            fontSize: 24.px,
            margin: Margin.only(top: 4.px, bottom: 16.px),
          ),
          [
            Component.text('Configured Specials (${controller.specials.length})'),
          ],
        ),
        if (controller.specials.isEmpty)
          const p(classes: 'section-subtitle', [
            Component.text('No specials configured yet. Create one to showcase on your site.'),
          ])
        else
          div(classes: 'cms-stack-sm', [
            for (final special in controller.specials) _buildSpecialCard(special, controller),
          ]),
      ]),
    ]);
  }

  Component _buildSpecialCard(StudioSpecial special, CmsController controller) {
    final targetLabel = special.targetPackageId == null
        ? 'All Packages'
        : controller.packages
                  .where((pkg) => pkg.id == special.targetPackageId)
                  .map((pkg) => pkg.title)
                  .firstOrNull ??
              'Selected Package';

    return article(classes: 'cms-client-card', [
      div(
        styles: Styles(
          display: Display.flex,
          justifyContent: JustifyContent.spaceBetween,
          alignItems: AlignItems.start,
          gap: Gap.all(10.px),
        ),
        [
          div([
            strong(styles: Styles(fontSize: 16.px), [Component.text(special.title)]),
            div(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
              Component.text('$targetLabel · ${special.validUntilLabel}'),
            ]),
          ]),
          span(
            classes:
                'status-badge ${special.isActive ? 'status-badge--confirmed' : 'status-badge--pending'}',
            [Component.text(special.isActive ? 'Live on Site' : 'Paused')],
          ),
        ],
      ),
      div(
        styles: Styles(
          display: Display.flex,
          alignItems: AlignItems.center,
          gap: Gap.all(8.px),
        ),
        [
          span(classes: 'confirmation-ref', [Component.text(special.code)]),
          strong(styles: const Styles(color: Color('#9A5B40')), [
            Component.text('${special.discountPercent}% OFF'),
          ]),
        ],
      ),
      div(
        styles: Styles(
          display: Display.flex,
          gap: Gap.all(8.px),
          padding: Padding.only(top: 8.px),
          border: Border.only(
            top: BorderSide.solid(color: const Color('#E3DACD'), width: 1.px),
          ),
        ),
        [
          button(
            key: ValueKey('cms-toggle-special-${special.id}'),
            type: ButtonType.button,
            classes: 'btn ${special.isActive ? 'btn--outline' : 'btn--accent'} btn--sm',
            styles: const Styles(flex: Flex(grow: 1)),
            onClick: () => controller.toggleSpecial(special.id),
            [Component.text(special.isActive ? 'Pause' : 'Activate')],
          ),
          button(
            key: ValueKey('cms-delete-special-${special.id}'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm',
            onClick: () => controller.removeSpecial(special.id),
            [const Component.text('Delete')],
          ),
        ],
      ),
    ]);
  }

  // ===========================================================================
  // TAB 4: CLIENT DIRECTORY
  // ===========================================================================
  Component _buildClientsPanel(CmsController controller) {
    final clients = controller.clientSummaries;

    return section(classes: 'cms-panel', [
      div(styles: Styles(margin: Margin.only(bottom: 20.px)), [
        const span(classes: 'eyebrow', [Component.text('CLIENT DIRECTORY')]),
        h3(
          styles: Styles(
            fontSize: 26.px,
            margin: Margin.only(top: 4.px),
          ),
          [
            Component.text('All Clients (${clients.length})'),
          ],
        ),
      ]),
      div(classes: 'cms-clients-grid', [
        for (final client in clients)
          article(classes: 'cms-client-card', [
            div(
              styles: Styles(
                display: Display.flex,
                justifyContent: JustifyContent.spaceBetween,
                alignItems: AlignItems.start,
                gap: Gap.all(8.px),
              ),
              [
                div([
                  strong(styles: Styles(fontSize: 16.px), [Component.text(client.clientName)]),
                  div(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
                    Component.text(client.clientEmail),
                  ]),
                ]),
                span(classes: 'status-badge status-badge--confirmed', [
                  Component.text(
                    '${client.bookingCount} ${client.bookingCount == 1 ? 'shoot' : 'shoots'}',
                  ),
                ]),
              ],
            ),
            div(styles: Styles(fontSize: 13.px, color: const Color('#5C534B')), [
              Component.text(client.clientPhone),
            ]),
            div(
              styles: Styles(
                display: Display.flex,
                justifyContent: JustifyContent.spaceBetween,
                padding: Padding.only(top: 10.px),
                border: Border.only(
                  top: BorderSide.solid(color: const Color('#E3DACD'), width: 1.px),
                ),
                fontSize: 13.px,
              ),
              [
                span(styles: const Styles(color: Color('#8A7F75')), [
                  Component.text('Last: ${DateFormatter.formatShortDate(client.lastSessionDate)}'),
                ]),
                strong([Component.text(CurrencyFormatter.formatNad(client.totalSpendCents))]),
              ],
            ),
          ]),
      ]),
    ]);
  }

  // ===========================================================================
  // TAB 5: STUDIO CONTROLS & POLICIES
  // ===========================================================================
  Component _buildStudioControlsPanel(CmsController controller) {
    final settings = controller.settings;
    const depositChoices = [20, 30, 50];

    return div(classes: 'cms-two-col', [
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('STOREFRONT SETTINGS')]),
        h3(
          styles: Styles(
            fontSize: 26.px,
            margin: Margin.only(top: 4.px, bottom: 16.px),
          ),
          [
            const Component.text('Studio Controls & Policies'),
          ],
        ),
        div(classes: 'cms-stack-sm', [
          div(classes: 'cms-list-row', [
            div([
              const strong([Component.text('Booking Intake Status')]),
              div(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
                Component.text(
                  settings.acceptingBookings
                      ? 'Storefront hero displays "Now Booking Upcoming Season"'
                      : 'Storefront hero switches to "Waitlist Only — Limited Dates"',
                ),
              ]),
            ]),
            button(
              key: const ValueKey('cms-toggle-accepting-bookings'),
              type: ButtonType.button,
              classes: 'btn ${settings.acceptingBookings ? 'btn--accent' : 'btn--outline'} btn--sm',
              onClick: controller.toggleAcceptingBookings,
              [Component.text(settings.acceptingBookings ? 'Accepting' : 'Waitlist')],
            ),
          ]),
          div(classes: 'cms-subcard', [
            const span(classes: 'form-label', [Component.text('Studio Retainer Deposit (%)')]),
            p(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
              const Component.text(
                'Controls the estimated NAD deposit shown in the customer booking summary.',
              ),
            ]),
            div(classes: 'cms-chip-grid', [
              for (final pct in depositChoices)
                button(
                  type: ButtonType.button,
                  classes:
                      'cms-chip ${settings.depositPercentage == pct ? 'cms-chip--active' : ''}',
                  onClick: () => controller.setDepositPercentage(pct),
                  [Component.text('$pct% Retainer')],
                ),
            ]),
          ]),
        ]),
      ]),
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('CATALOG VISIBILITY')]),
        h3(
          styles: Styles(
            fontSize: 24.px,
            margin: Margin.only(top: 4.px, bottom: 14.px),
          ),
          [
            const Component.text('Package Visibility'),
          ],
        ),
        p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 16.px)), [
          const Component.text(
            'Temporarily hide a package from the public storefront without deleting it.',
          ),
        ]),
        div(classes: 'cms-stack-sm', [
          for (final pkg in controller.packages)
            div(classes: 'cms-list-row', [
              div([
                strong([Component.text(pkg.title)]),
                div(styles: Styles(fontSize: 12.5.px, color: const Color('#8A7F75')), [
                  Component.text(
                    '${CurrencyFormatter.formatNad(pkg.priceCents)} · ${DateFormatter.formatDuration(pkg.durationMinutes)}',
                  ),
                ]),
              ]),
              button(
                type: ButtonType.button,
                classes:
                    'btn ${settings.hiddenPackageIds.contains(pkg.id) ? 'btn--outline' : 'btn--primary'} btn--sm',
                onClick: () => controller.togglePackageVisibility(pkg.id),
                [
                  Component.text(
                    settings.hiddenPackageIds.contains(pkg.id) ? 'Hidden' : 'Visible',
                  ),
                ],
              ),
            ]),
        ]),
      ]),
    ]);
  }
}
