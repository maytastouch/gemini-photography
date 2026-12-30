import 'package:gemini_photography/core/theme/global_styles.dart';
import 'package:test/test.dart';

void main() {
  group('globalStyles contrast & specificity guards', () {
    final renderedCss = globalStyles.map((rule) => rule.toCss()).join('\n');

    test('time slot hover rule never overrides selected slot background', () {
      expect(renderedCss, contains('.slot-btn:hover:not(:disabled):not(.slot-btn--selected)'));
      expect(renderedCss, contains('.slot-btn.slot-btn--selected:hover'));
      expect(renderedCss, contains('.slot-btn.slot-btn--selected:active'));
    });

    test('calendar day hover rule never overrides selected day background', () {
      expect(renderedCss, contains('.cal-day:hover:not(:disabled):not(.cal-day--selected)'));
      expect(renderedCss, contains('.cal-day.cal-day--selected:hover'));
      expect(renderedCss, contains('.cal-day.cal-day--selected:active'));
    });

    test('CMS nav tab hover rule never overrides active tab contrast', () {
      expect(renderedCss, contains('.cms-nav-btn:hover:not(.cms-nav-btn--active)'));
      expect(renderedCss, contains('.cms-nav-btn.cms-nav-btn--active:hover'));
    });

    test('mobile CMS booking card places client name cleanly in top header row', () {
      expect(renderedCss, contains('"client status"'));
      expect(renderedCss, contains('.cms-cell--client'));
    });
  });
}
