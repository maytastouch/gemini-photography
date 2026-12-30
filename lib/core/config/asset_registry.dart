/// Describes a plug-and-play visual asset slot.
///
/// To swap in final client photography later, drop the real image files into
/// `web/assets/photos/` and update the [src] paths in [AssetRegistry].
class StudioAsset {
  const StudioAsset({
    required this.key,
    required this.src,
    required this.alt,
    required this.recommendedRatio,
  });

  final String key;
  final String src;
  final String alt;
  final String recommendedRatio;
}

/// Central registry of every visual placeholder used across the storefront.
///
/// Keeping all asset paths here ensures you can swap placeholder SVGs for
/// client JPG/WebP photography in one place without touching UI components.
abstract final class AssetRegistry {
  static const StudioAsset heroPrimary = StudioAsset(
    key: 'hero_primary',
    src: 'assets/placeholders/hero-editorial.svg',
    alt: 'Editorial natural-light portrait study in warm sunlit studio',
    recommendedRatio: '4:5',
  );

  static const StudioAsset studioStory = StudioAsset(
    key: 'studio_story',
    src: 'assets/placeholders/studio-story.svg',
    alt: 'Behind the lens at Gemini Photography studio',
    recommendedRatio: '4:5',
  );

  static const StudioAsset packageEssentials = StudioAsset(
    key: 'pkg_essentials',
    src: 'assets/placeholders/pkg-essentials.svg',
    alt: 'Essentials Portrait Session cover image',
    recommendedRatio: '4:3',
  );

  static const StudioAsset packageSignature = StudioAsset(
    key: 'pkg_signature',
    src: 'assets/placeholders/pkg-signature.svg',
    alt: 'Signature Lifestyle Story cover image',
    recommendedRatio: '4:3',
  );

  static const StudioAsset packageEditorial = StudioAsset(
    key: 'pkg_editorial',
    src: 'assets/placeholders/pkg-editorial.svg',
    alt: 'Full-Day Editorial Collection cover image',
    recommendedRatio: '4:3',
  );

  static const Map<String, StudioAsset> portfolio = {
    'portfolio_1': StudioAsset(
      key: 'portfolio_1',
      src: 'assets/placeholders/portfolio-1.svg',
      alt: 'Morning Light in the Loft — Editorial Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_2': StudioAsset(
      key: 'portfolio_2',
      src: 'assets/placeholders/portfolio-2.svg',
      alt: 'Coastal Golden Hour — Lifestyle Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_3': StudioAsset(
      key: 'portfolio_3',
      src: 'assets/placeholders/portfolio-3.svg',
      alt: 'Quiet Studio Study — Portrait Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_4': StudioAsset(
      key: 'portfolio_4',
      src: 'assets/placeholders/portfolio-4.svg',
      alt: 'Autumn Vows at Dusk — Couples Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_5': StudioAsset(
      key: 'portfolio_5',
      src: 'assets/placeholders/portfolio-5.svg',
      alt: 'Botanical Atelier — Editorial Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_6': StudioAsset(
      key: 'portfolio_6',
      src: 'assets/placeholders/portfolio-6.svg',
      alt: 'Sunday Terrace — Lifestyle Series',
      recommendedRatio: '4:5',
    ),
  };

  static const Map<String, StudioAsset> packages = {
    'pkg_essentials': packageEssentials,
    'pkg_signature': packageSignature,
    'pkg_editorial': packageEditorial,
  };

  static StudioAsset resolve(String key) {
    if (key == heroPrimary.key) return heroPrimary;
    if (key == studioStory.key) return studioStory;
    return packages[key] ?? portfolio[key] ?? heroPrimary;
  }
}
