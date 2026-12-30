import '../entities/portfolio_item.dart';

/// Filters portfolio gallery entries by editorial category.
class FilterPortfolio {
  const FilterPortfolio();

  List<PortfolioItem> call({
    required List<PortfolioItem> items,
    required PortfolioCategory category,
  }) {
    if (category == PortfolioCategory.all) {
      return List<PortfolioItem>.unmodifiable(items);
    }
    return List<PortfolioItem>.unmodifiable(
      items.where((item) => item.category == category),
    );
  }
}
