import '../../domain/entities/portfolio_item.dart';
import '../../domain/repositories/studio_content_repository.dart';
import '../../domain/usecases/filter_portfolio.dart';
import 'listenable_state.dart';

/// Presentation controller for portfolio gallery filtering and lightbox state.
class PortfolioController extends ListenableState {
  PortfolioController({
    required StudioContentRepository contentRepository,
    required FilterPortfolio filterPortfolio,
  }) : _filterPortfolio = filterPortfolio,
       allItems = contentRepository.getPortfolioItems() {
    _filteredItems = _filterPortfolio(items: allItems, category: _selectedCategory);
  }

  final FilterPortfolio _filterPortfolio;
  final List<PortfolioItem> allItems;

  PortfolioCategory _selectedCategory = PortfolioCategory.all;
  late List<PortfolioItem> _filteredItems;
  int? _activeLightboxIndex;

  PortfolioCategory get selectedCategory => _selectedCategory;
  List<PortfolioItem> get filteredItems => _filteredItems;
  int? get activeLightboxIndex => _activeLightboxIndex;

  PortfolioItem? get activeLightboxItem {
    final idx = _activeLightboxIndex;
    if (idx == null || idx < 0 || idx >= _filteredItems.length) return null;
    return _filteredItems[idx];
  }

  void selectCategory(PortfolioCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _filteredItems = _filterPortfolio(items: allItems, category: category);
    _activeLightboxIndex = null;
    notifyListeners();
  }

  void openLightbox(PortfolioItem item) {
    final index = _filteredItems.indexWhere((element) => element.id == item.id);
    if (index == -1) return;
    _activeLightboxIndex = index;
    notifyListeners();
  }

  void closeLightbox() {
    if (_activeLightboxIndex == null) return;
    _activeLightboxIndex = null;
    notifyListeners();
  }

  void nextLightboxItem() {
    final idx = _activeLightboxIndex;
    if (idx == null || _filteredItems.isEmpty) return;
    _activeLightboxIndex = (idx + 1) % _filteredItems.length;
    notifyListeners();
  }

  void previousLightboxItem() {
    final idx = _activeLightboxIndex;
    if (idx == null || _filteredItems.isEmpty) return;
    _activeLightboxIndex = (idx - 1 + _filteredItems.length) % _filteredItems.length;
    notifyListeners();
  }
}
