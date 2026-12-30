import 'package:gemini_photography/presentation/components/calendar_widget.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('CalendarWidget', () {
    testComponents('renders month header, weekday labels, and selects open date', (tester) async {
      DateTime? selected;
      var nextClicks = 0;

      tester.pumpComponent(
        CalendarWidget(
          focusedMonth: DateTime(2027, 1, 1),
          selectedDate: DateTime(2027, 1, 12),
          today: DateTime(2027, 1, 10),
          isDateSelectable: (date) =>
              date.weekday != DateTime.sunday && !date.isBefore(DateTime(2027, 1, 10)),
          hasIndicator: (date) => date.day == 15,
          onSelectDate: (date) => selected = date,
          onPreviousMonth: () {},
          onNextMonth: () => nextClicks++,
        ),
      );

      expect(find.text('January 2027'), findsOneComponent);
      expect(find.text('Mon'), findsOneComponent);
      expect(find.text('Sat'), findsOneComponent);

      await tester.click(find.byKey(const ValueKey('cal-day-2027-01-15')));
      expect(selected, equals(DateTime(2027, 1, 15)));

      await tester.click(find.byKey(const ValueKey('cal-next-month')));
      expect(nextClicks, equals(1));
    });
  });
}
