import 'package:gemini_photography/core/theme/global_styles.dart';
import 'package:test/test.dart';

void main() {
  group('globalStyles contrast & specificity guards', () {
    final renderedCss = globalStyles.map((rule) => rule.toCss()).join('\n');

    test('time slot hover rule never overrides selected slot background', () {
      expect(renderedCss, contains('.slot-btn:hover:not(:disabled):not(.slot-btn--selected)'));
      expect(renderedCss, contains('.slot-btn.slot-btn--selected:hover'));
    });

    test('calendar day hover rule never overrides selected day background', () {
      expect(renderedCss, contains('.cal-day:hover:not(:disabled):not(.cal-day--selected)'));
      expect(renderedCss, contains('.cal-day.cal-day--selected:hover'));
    });
  });
}
