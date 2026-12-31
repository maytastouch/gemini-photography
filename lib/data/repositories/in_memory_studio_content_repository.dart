import '../../core/config/asset_registry.dart';
import '../../domain/entities/faq_item.dart';
import '../../domain/entities/portfolio_item.dart';
import '../../domain/entities/testimonial.dart';
import '../../domain/repositories/studio_content_repository.dart';

/// Reactive in-memory repository for storefront editorial content & media slots.
class InMemoryStudioContentRepository implements StudioContentRepository {
  InMemoryStudioContentRepository({
    required List<PortfolioItem> portfolioItems,
    required List<Testimonial> testimonials,
    required List<FaqItem> faqItems,
  }) : _portfolioItems = List<PortfolioItem>.from(portfolioItems),
       _testimonials = List<Testimonial>.unmodifiable(testimonials),
       _faqItems = List<FaqItem>.unmodifiable(faqItems);

  final List<PortfolioItem> _portfolioItems;
  final List<Testimonial> _testimonials;
  final List<FaqItem> _faqItems;
  final Map<String, String> _siteImageOverrides = {};
  final List<void Function()> _listeners = [];

  void addListener(void Function() listener) => _listeners.add(listener);

  void removeListener(void Function() listener) => _listeners.remove(listener);

  void _notify() {
    for (final listener in List<void Function()>.of(_listeners)) {
      listener();
    }
  }

  @override
  List<PortfolioItem> getPortfolioItems() => List<PortfolioItem>.unmodifiable(_portfolioItems);

  @override
  List<Testimonial> getTestimonials() => _testimonials;

  @override
  List<FaqItem> getFaqItems() => _faqItems;

  @override
  String resolveImageSrc(String assetKey) {
    return _siteImageOverrides[assetKey] ?? AssetRegistry.resolve(assetKey).src;
  }

  @override
  String resolvePortfolioImageSrc(PortfolioItem item) {
    final custom = item.customImageUrl;
    if (custom != null && custom.trim().isNotEmpty) {
      return custom;
    }
    return resolveImageSrc(item.imageAssetKey);
  }

  @override
  bool hasImageOverride(String assetKey) => _siteImageOverrides.containsKey(assetKey);

  @override
  void replaceSiteImage(String assetKey, String imageSrc) {
    final trimmed = imageSrc.trim();
    if (trimmed.isEmpty) return;
    _siteImageOverrides[assetKey] = trimmed;
    _notify();
  }

  @override
  void resetSiteImage(String assetKey) {
    if (_siteImageOverrides.remove(assetKey) != null) {
      _notify();
    }
  }

  @override
  PortfolioItem addPortfolioItem(PortfolioItem item) {
    _portfolioItems.insert(0, item);
    _notify();
    return item;
  }

  @override
  PortfolioItem replacePortfolioImage(String itemId, String imageSrc) {
    final index = _portfolioItems.indexWhere((item) => item.id == itemId);
    if (index == -1) {
      throw ArgumentError.value(itemId, 'itemId', 'Portfolio item not found');
    }
    final updated = _portfolioItems[index].copyWith(customImageUrl: imageSrc.trim());
    _portfolioItems[index] = updated;
    _notify();
    return updated;
  }

  @override
  void removePortfolioItem(String itemId) {
    _portfolioItems.removeWhere((item) => item.id == itemId);
    _notify();
  }
}
