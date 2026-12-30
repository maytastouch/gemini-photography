import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_studio_content_repository.dart';
import 'package:gemini_photography/domain/entities/portfolio_item.dart';
import 'package:gemini_photography/domain/usecases/filter_portfolio.dart';
import 'package:gemini_photography/presentation/state/portfolio_controller.dart';
import 'package:test/test.dart';

void main() {
  group('PortfolioController', () {
    late PortfolioController controller;

    setUp(() {
      final repo = InMemoryStudioContentRepository(
        portfolioItems: MockStudioSeed.portfolioItems,
        testimonials: MockStudioSeed.testimonials,
        faqItems: MockStudioSeed.faqItems,
      );
      controller = PortfolioController(
        contentRepository: repo,
        filterPortfolio: const FilterPortfolio(),
      );
    });

    test('filters items by category and closes any open lightbox on filter change', () {
      expect(controller.filteredItems, hasLength(MockStudioSeed.portfolioItems.length));

      controller.openLightbox(controller.filteredItems.first);
      expect(controller.activeLightboxItem, isNotNull);

      controller.selectCategory(PortfolioCategory.editorial);
      expect(
        controller.filteredItems.every((i) => i.category == PortfolioCategory.editorial),
        isTrue,
      );
      expect(controller.activeLightboxItem, isNull);
    });

    test('cycles cleanly through lightbox items with wrap-around', () {
      final items = controller.filteredItems;
      controller.openLightbox(items.first);
      expect(controller.activeLightboxItem!.id, equals(items.first.id));

      controller.previousLightboxItem();
      expect(controller.activeLightboxItem!.id, equals(items.last.id));

      controller.nextLightboxItem();
      expect(controller.activeLightboxItem!.id, equals(items.first.id));

      controller.closeLightbox();
      expect(controller.activeLightboxItem, isNull);
    });
  });
}
