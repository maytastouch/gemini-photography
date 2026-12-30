import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../core/config/brand_config.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../domain/entities/booking.dart';
import '../../state/cms_controller.dart';
import '../calendar_widget.dart';
import 'cms_booking_drawer.dart';

/// Photographer's internal CMS dashboard for managing client bookings,
/// viewing the monthly shoot calendar, and browsing the client directory.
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
          div([
            const span(classes: 'eyebrow', [Component.text('PHOTOGRAPHER WORKSPACE · NAD')]),
            h1(
              styles: Styles(
                fontSize: 34.px,
                margin: Margin.only(top: 4.px),
              ),
              [
                const Component.text('Studio Overview'),
              ],
            ),
          ]),
          button(
            key: const ValueKey('cms-back-to-site'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm',
            onClick: component.onBackToSite,
            [const Component.text('← Back to Customer Storefront')],
          ),
        ]),
        _buildStatsRow(stats),
        switch (controller.activeTab) {
          CmsTab.bookings => _buildBookingsPanel(controller),
          CmsTab.calendar => _buildCalendarPanel(controller),
          CmsTab.clients => _buildClientsPanel(controller),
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
        const div(classes: 'cms-sidebar__brand', [
          span(classes: 'cms-sidebar__sub', [Component.text('STUDIO CMS')]),
          span(classes: 'cms-sidebar__title', [Component.text(BrandConfig.studioName)]),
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
          const p([Component.text('Mock UI Workspace')]),
          p(styles: Styles(margin: Margin.only(top: 4.px)), [
            const Component.text('Bookings created on the live site sync here immediately.'),
          ]),
        ],
      ),
    ]);
  }

  Component _buildStatsRow(CmsStudioStats stats) {
    return div(classes: 'cms-stats-grid', [
      _statCard('Total Bookings', '${stats.totalBookings}'),
      _statCard('Pending Approval', '${stats.pendingCount}'),
      _statCard('Confirmed (NAD)', CurrencyFormatter.formatNad(stats.confirmedRevenueCents)),
      _statCard('Unique Clients', '${stats.uniqueClientCount}'),
    ]);
  }

  Component _statCard(String labelText, String value) {
    return div(classes: 'cms-stat-card', [
      div(classes: 'cms-stat-label', [Component.text(labelText)]),
      div(classes: 'cms-stat-val', [Component.text(value)]),
    ]);
  }

  Component _buildBookingsPanel(CmsController controller) {
    final bookings = controller.filteredBookings;

    return section(classes: 'cms-panel', [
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
      td(
        attributes: const {'data-label': 'Reference'},
        [
          span(classes: 'confirmation-ref', [Component.text(booking.referenceCode)]),
        ],
      ),
      td(
        attributes: const {'data-label': 'Client'},
        [
          div(styles: const Styles(fontWeight: FontWeight.w600), [
            Component.text(booking.clientName),
          ]),
          div(styles: Styles(fontSize: 12.px, color: const Color('#8A7F75')), [
            Component.text(booking.clientEmail),
          ]),
        ],
      ),
      td(attributes: const {'data-label': 'Package'}, [Component.text(booking.packageTitle)]),
      td(
        attributes: const {'data-label': 'Session'},
        [
          div([Component.text(DateFormatter.formatShortDate(booking.date))]),
          div(styles: Styles(fontSize: 12.px, color: const Color('#8A7F75')), [
            Component.text(
              '${booking.timeSlotLabel} · ${DateFormatter.formatDuration(booking.durationMinutes)}',
            ),
          ]),
        ],
      ),
      td(
        attributes: const {'data-label': 'Total (NAD)'},
        [
          strong([Component.text(CurrencyFormatter.formatNad(booking.totalPriceCents))]),
        ],
      ),
      td(
        attributes: const {'data-label': 'Status'},
        [
          span(classes: 'status-badge status-badge--${booking.status.name}', [
            Component.text(booking.status.label),
          ]),
        ],
      ),
      td(
        attributes: const {'data-label': ''},
        classes: 'cms-booking-row__action',
        [
          button(
            key: ValueKey('cms-inspect-${booking.id}'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm cms-inspect-btn',
            onClick: () => controller.selectBooking(booking.id),
            [const Component.text('Inspect')],
          ),
        ],
      ),
    ]);
  }

  Component _buildCalendarPanel(CmsController controller) {
    final dayBookings = controller.bookingsOnDate(controller.selectedCalendarDate);

    return section(classes: 'cms-panel', [
      div(classes: 'cms-calendar-split', [
        CalendarWidget(
          focusedMonth: controller.focusedMonth,
          selectedDate: controller.selectedCalendarDate,
          today: DateFormatter.dateOnly(DateTime.now()),
          isDateSelectable: (_) => true,
          hasIndicator: (date) => controller.bookingsOnDate(date).isNotEmpty,
          onSelectDate: controller.selectCalendarDate,
          onPreviousMonth: controller.previousMonth,
          onNextMonth: controller.nextMonth,
          legendNote: 'Dot indicates scheduled photography session(s)',
        ),
        div([
          const span(classes: 'eyebrow', [Component.text('DAILY SHOOT AGENDA')]),
          h3(
            styles: Styles(
              fontSize: 26.px,
              margin: Margin.only(top: 6.px, bottom: 16.px),
            ),
            [
              const Component.text('Daily Shoot Agenda'),
            ],
          ),
          p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 18.px)), [
            Component.text(DateFormatter.formatLongDate(controller.selectedCalendarDate)),
          ]),
          if (dayBookings.isEmpty)
            const p(classes: 'section-subtitle', [
              Component.text('No sessions scheduled for this date.'),
            ])
          else
            div(
              styles: Styles(
                display: Display.flex,
                flexDirection: FlexDirection.column,
                gap: Gap.all(12.px),
              ),
              [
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
              ],
            ),
        ]),
      ]),
    ]);
  }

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
              styles: const Styles(
                display: Display.flex,
                justifyContent: JustifyContent.spaceBetween,
                alignItems: AlignItems.start,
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
}
