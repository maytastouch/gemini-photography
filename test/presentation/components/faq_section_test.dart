import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/presentation/components/faq_section.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('FaqSection', () {
    testComponents('renders FAQ questions and toggles answers on click', (tester) async {
      tester.pumpComponent(const FaqSection(items: MockStudioSeed.faqItems));

      final first = MockStudioSeed.faqItems.first;
      final second = MockStudioSeed.faqItems[1];

      expect(find.text(first.question), findsOneComponent);
      // First item open by default
      expect(find.text(first.answer), findsOneComponent);
      expect(find.text(second.answer), findsNothing);

      // Click second question to expand it
      await tester.click(find.byKey(ValueKey('faq-toggle-${second.id}')));
      expect(find.text(second.answer), findsOneComponent);
    });
  });
}
