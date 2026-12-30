import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/utils/date_formatter.dart';

/// Reusable interactive monthly calendar used in both the storefront booking
/// studio and the photographer's CMS schedule view.
class CalendarWidget extends StatelessComponent {
  const CalendarWidget({
    required this.focusedMonth,
    required this.selectedDate,
    required this.today,
    required this.isDateSelectable,
    required this.hasIndicator,
    required this.onSelectDate,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.legendNote = 'Closed Sundays · Indicator marks active shoots or openings',
    super.key,
  });

  final DateTime focusedMonth;
  final DateTime selectedDate;
  final DateTime today;
  final bool Function(DateTime date) isDateSelectable;
  final bool Function(DateTime date) hasIndicator;
  final void Function(DateTime date) onSelectDate;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final String legendNote;

  @override
  Component build(BuildContext context) {
    final metrics = DateFormatter.monthGridMetrics(focusedMonth.year, focusedMonth.month);

    return div(classes: 'calendar-box', [
      div(classes: 'calendar-box__header', [
        div(classes: 'calendar-box__month', [
          Component.text(DateFormatter.formatMonthYear(focusedMonth)),
        ]),
        div(classes: 'calendar-box__nav', [
          button(
            key: const ValueKey('cal-prev-month'),
            type: ButtonType.button,
            classes: 'cal-nav-btn',
            attributes: {'aria-label': 'Previous month'},
            onClick: onPreviousMonth,
            [const Component.text('‹')],
          ),
          button(
            key: const ValueKey('cal-next-month'),
            type: ButtonType.button,
            classes: 'cal-nav-btn',
            attributes: {'aria-label': 'Next month'},
            onClick: onNextMonth,
            [const Component.text('›')],
          ),
        ]),
      ]),
      div(classes: 'calendar-weekdays', [
        for (final label in DateFormatter.weekdayLabels)
          div(classes: 'calendar-weekday', [Component.text(label)]),
      ]),
      div(classes: 'calendar-days', [
        for (var i = 0; i < metrics.leadingEmptyDays; i++) const div([]),
        for (var day = 1; day <= metrics.daysInMonth; day++) _buildDayCell(day),
      ]),
      div(classes: 'calendar-legend', [
        span([Component.text(legendNote)]),
      ]),
    ]);
  }

  Component _buildDayCell(int day) {
    final date = DateTime(focusedMonth.year, focusedMonth.month, day);
    final selectable = isDateSelectable(date);
    final isSelected = DateFormatter.isSameDay(date, selectedDate);
    final isToday = DateFormatter.isSameDay(date, today);
    final showDot = hasIndicator(date);

    final classes = [
      'cal-day',
      if (isSelected) 'cal-day--selected',
      if (isToday && !isSelected) 'cal-day--today',
      if (!selectable) 'cal-day--disabled',
    ].join(' ');

    return button(
      key: ValueKey('cal-day-${DateFormatter.dateKey(date)}'),
      type: ButtonType.button,
      disabled: !selectable,
      classes: classes,
      onClick: selectable ? () => onSelectDate(date) : null,
      [
        span([Component.text('$day')]),
        if (showDot) const span(classes: 'cal-day__dot', []),
      ],
    );
  }
}
