/// Describes a plug-and-play visual asset slot.
///
/// Swap or add photography files in `web/assets/photos/` and update the [src]
/// paths below without touching UI component code.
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

/// Central registry of every visual asset used across Gemini Photography.
abstract final class AssetRegistry {
  static const StudioAsset heroPrimary = StudioAsset(
    key: 'hero_primary',
    src: 'assets/photos/graduation-editorial.jpg',
    alt: 'Gemini Photography editorial graduation portrait in warm ochre blazer',
    recommendedRatio: '4:5',
  );

  static const StudioAsset studioStory = StudioAsset(
    key: 'studio_story',
    src: 'assets/photos/warm-interior-portrait.jpg',
    alt: 'Warm sunlit lifestyle portrait by Gemini Photography',
    recommendedRatio: '4:5',
  );

  static const StudioAsset packageEssentials = StudioAsset(
    key: 'pkg_essentials',
    src: 'assets/photos/outdoor-portrait.jpg',
    alt: 'The Essentials Portrait — sunlit outdoor portrait by Gemini Photography',
    recommendedRatio: '4:3',
  );

  static const StudioAsset packageSignature = StudioAsset(
    key: 'pkg_signature',
    src: 'assets/photos/evening-couple.jpg',
    alt: 'Signature Lifestyle Story — evening couple portrait by Gemini Photography',
    recommendedRatio: '4:3',
  );

  static const StudioAsset packageEditorial = StudioAsset(
    key: 'pkg_editorial',
    src: 'assets/photos/wedding-embrace.jpg',
    alt: 'Full-Day Editorial Collection — wedding embrace by Gemini Photography',
    recommendedRatio: '4:3',
  );

  static const Map<String, StudioAsset> portfolio = {
    'portfolio_1': StudioAsset(
      key: 'portfolio_1',
      src: 'assets/photos/graduation-editorial.jpg',
      alt: 'Milestone Editorial — Graduation Portrait Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_2': StudioAsset(
      key: 'portfolio_2',
      src: 'assets/photos/outdoor-portrait.jpg',
      alt: 'Golden Bokeh Garden — Lifestyle Portrait Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_3': StudioAsset(
      key: 'portfolio_3',
      src: 'assets/photos/child-portrait.jpg',
      alt: 'Crimson Satin Study — Intimate Studio Portrait',
      recommendedRatio: '4:5',
    ),
    'portfolio_4': StudioAsset(
      key: 'portfolio_4',
      src: 'assets/photos/evening-couple.jpg',
      alt: 'After Hours in Noir — Couples Portrait Series',
      recommendedRatio: '4:5',
    ),
    'portfolio_5': StudioAsset(
      key: 'portfolio_5',
      src: 'assets/photos/wedding-embrace.jpg',
      alt: 'The First Embrace — Bridal & Couples Collection',
      recommendedRatio: '4:5',
    ),
    'portfolio_6': StudioAsset(
      key: 'portfolio_6',
      src: 'assets/photos/warm-interior-portrait.jpg',
      alt: 'Sunlit Drapery — Warm Lifestyle Session',
      recommendedRatio: '4:5',
    ),
    'portfolio_7': StudioAsset(
      key: 'portfolio_7',
      src: 'assets/photos/suit-editorial.jpg',
      alt: 'Tailored Presence — Executive Editorial Portrait',
      recommendedRatio: '4:5',
    ),
    'portfolio_8': StudioAsset(
      key: 'portfolio_8',
      src: 'assets/photos/venue-lifestyle.jpg',
      alt: 'Golden Hallway — Full-Length Lifestyle Portrait',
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
