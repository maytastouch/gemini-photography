import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_studio_content_repository.dart';
import 'package:gemini_photography/domain/usecases/filter_portfolio.dart';
import 'package:gemini_photography/presentation/components/portfolio_section.dart';
import 'package:gemini_photography/presentation/state/portfolio_controller.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('PortfolioSection', () {
    testComponents('filters gallery by category and opens/closes lightbox modal', (tester) async {
      final controller = PortfolioController(
        contentRepository: InMemoryStudioContentRepository(
          portfolioItems: MockStudioSeed.portfolioItems,
          testimonials: MockStudioSeed.testimonials,
          faqItems: MockStudioSeed.faqItems,
        ),
        filterPortfolio: const FilterPortfolio(),
      );

      tester.pumpComponent(PortfolioSection(controller: controller));

      expect(find.text('Morning Light in the Loft'), findsOneComponent);
      expect(find.text('Coastal Golden Hour'), findsOneComponent);

      // Filter to Editorial
      await tester.click(find.byKey(const ValueKey('portfolio-filter-editorial')));
      expect(find.text('Morning Light in the Loft'), findsOneComponent);
      expect(find.text('Coastal Golden Hour'), findsNothing);

      // Open lightbox
      await tester.click(find.byKey(const ValueKey('portfolio-card-pf-1')));
      expect(find.byKey(const ValueKey('portfolio-lightbox')), findsOneComponent);

      // Close lightbox
      await tester.click(find.byKey(const ValueKey('lightbox-close')));
      expect(find.byKey(const ValueKey('portfolio-lightbox')), findsNothing);
    });
  });
}
