import 'package:gemini_photography/domain/entities/portfolio_item.dart';
import 'package:gemini_photography/domain/usecases/filter_portfolio.dart';
import 'package:test/test.dart';

void main() {
  const items = [
    PortfolioItem(
      id: 'p1',
      title: 'Morning Loft',
      category: PortfolioCategory.editorial,
      location: 'Arts District',
      year: '2026',
      caption: 'Editorial daylight study',
      imageAssetKey: 'portfolio_1',
    ),
    PortfolioItem(
      id: 'p2',
      title: 'Golden Dunes',
      category: PortfolioCategory.lifestyle,
      location: 'Coastline',
      year: '2026',
      caption: 'Warm evening breeze',
      imageAssetKey: 'portfolio_2',
    ),
    PortfolioItem(
      id: 'p3',
      title: 'Quiet Portrait',
      category: PortfolioCategory.portraits,
      location: 'Studio 4B',
      year: '2026',
      caption: 'Minimalist monochrome light',
      imageAssetKey: 'portfolio_3',
    ),
  ];

  group('FilterPortfolio', () {
    const filter = FilterPortfolio();

    test('returns all items when PortfolioCategory.all is selected', () {
      expect(filter(items: items, category: PortfolioCategory.all), hasLength(3));
    });

    test('returns only matching items for a specific category', () {
      final result = filter(items: items, category: PortfolioCategory.lifestyle);
      expect(result, hasLength(1));
      expect(result.single.id, equals('p2'));
    });
  });
}
