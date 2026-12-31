/// Categories used to filter the editorial portfolio gallery.
enum PortfolioCategory {
  all('All Work'),
  editorial('Editorial'),
  lifestyle('Lifestyle'),
  portraits('Portraits'),
  couples('Couples');

  const PortfolioCategory(this.label);

  final String label;
}

/// A curated portfolio entry displayed in the gallery and lightbox.
class PortfolioItem {
  const PortfolioItem({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.year,
    required this.caption,
    required this.imageAssetKey,
    this.customImageUrl,
  });

  final String id;
  final String title;
  final PortfolioCategory category;
  final String location;
  final String year;
  final String caption;
  final String imageAssetKey;

  /// Optional photographer-uploaded or replaced image URL overriding [imageAssetKey].
  final String? customImageUrl;

  PortfolioItem copyWith({
    String? title,
    PortfolioCategory? category,
    String? location,
    String? year,
    String? caption,
    String? customImageUrl,
  }) {
    return PortfolioItem(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      location: location ?? this.location,
      year: year ?? this.year,
      caption: caption ?? this.caption,
      imageAssetKey: imageAssetKey,
      customImageUrl: customImageUrl ?? this.customImageUrl,
    );
  }
}
