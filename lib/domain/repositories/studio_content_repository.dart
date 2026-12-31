import '../entities/faq_item.dart';
import '../entities/portfolio_item.dart';
import '../entities/testimonial.dart';

/// Contract for editorial content and photographer-managed media assets.
abstract interface class StudioContentRepository {
  List<PortfolioItem> getPortfolioItems();
  List<Testimonial> getTestimonials();
  List<FaqItem> getFaqItems();

  /// Resolves the active image source for a named site slot (`hero_primary`,
  /// `pkg_essentials`, `pkg_signature`, `pkg_editorial`, etc.).
  String resolveImageSrc(String assetKey);

  /// Resolves the active image source for a [PortfolioItem].
  String resolvePortfolioImageSrc(PortfolioItem item);

  bool hasImageOverride(String assetKey);
  void replaceSiteImage(String assetKey, String imageSrc);
  void resetSiteImage(String assetKey);

  PortfolioItem addPortfolioItem(PortfolioItem item);
  PortfolioItem replacePortfolioImage(String itemId, String imageSrc);
  void removePortfolioItem(String itemId);
}
