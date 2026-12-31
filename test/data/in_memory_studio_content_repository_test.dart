import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_studio_content_repository.dart';
import 'package:gemini_photography/domain/entities/portfolio_item.dart';
import 'package:test/test.dart';

void main() {
  group('InMemoryStudioContentRepository media management', () {
    late InMemoryStudioContentRepository repo;
    var notifications = 0;

    setUp(() {
      notifications = 0;
      repo = InMemoryStudioContentRepository(
        portfolioItems: MockStudioSeed.portfolioItems,
        testimonials: MockStudioSeed.testimonials,
        faqItems: MockStudioSeed.faqItems,
      )..addListener(() => notifications++);
    });

    test('replaces and resets storefront showcase images and notifies listeners', () {
      final originalHero = repo.resolveImageSrc('hero_primary');
      expect(originalHero, contains('graduation-editorial.jpg'));
      expect(repo.hasImageOverride('hero_primary'), isFalse);

      repo.replaceSiteImage('hero_primary', 'blob:https://example.com/custom-hero');
      expect(repo.resolveImageSrc('hero_primary'), equals('blob:https://example.com/custom-hero'));
      expect(repo.hasImageOverride('hero_primary'), isTrue);
      expect(notifications, equals(1));

      repo.resetSiteImage('hero_primary');
      expect(repo.resolveImageSrc('hero_primary'), equals(originalHero));
      expect(repo.hasImageOverride('hero_primary'), isFalse);
      expect(notifications, equals(2));
    });

    test('adds, replaces image on, and removes portfolio gallery items', () {
      final initialCount = repo.getPortfolioItems().length;

      final added = repo.addPortfolioItem(
        const PortfolioItem(
          id: 'pf-custom-1',
          title: 'Sunset Dunes Elopement',
          category: PortfolioCategory.couples,
          location: 'Swakopmund',
          year: '2026',
          caption: 'Golden hour coastal vows',
          imageAssetKey: 'portfolio_1',
          customImageUrl: 'blob:https://example.com/dunes',
        ),
      );
      expect(repo.getPortfolioItems(), hasLength(initialCount + 1));
      expect(repo.getPortfolioItems().first.id, equals(added.id));
      expect(repo.resolvePortfolioImageSrc(added), equals('blob:https://example.com/dunes'));

      final replaced = repo.replacePortfolioImage(
        added.id,
        'blob:https://example.com/dunes-v2',
      );
      expect(repo.resolvePortfolioImageSrc(replaced), equals('blob:https://example.com/dunes-v2'));

      repo.removePortfolioItem(added.id);
      expect(repo.getPortfolioItems(), hasLength(initialCount));
    });
  });
}
