import '../../domain/entities/faq_item.dart';
import '../../domain/entities/portfolio_item.dart';
import '../../domain/entities/testimonial.dart';
import '../../domain/repositories/studio_content_repository.dart';

/// In-memory repository for storefront editorial content.
class InMemoryStudioContentRepository implements StudioContentRepository {
  InMemoryStudioContentRepository({
    required List<PortfolioItem> portfolioItems,
    required List<Testimonial> testimonials,
    required List<FaqItem> faqItems,
  }) : _portfolioItems = List<PortfolioItem>.unmodifiable(portfolioItems),
       _testimonials = List<Testimonial>.unmodifiable(testimonials),
       _faqItems = List<FaqItem>.unmodifiable(faqItems);

  final List<PortfolioItem> _portfolioItems;
  final List<Testimonial> _testimonials;
  final List<FaqItem> _faqItems;

  @override
  List<PortfolioItem> getPortfolioItems() => _portfolioItems;

  @override
  List<Testimonial> getTestimonials() => _testimonials;

  @override
  List<FaqItem> getFaqItems() => _faqItems;
}
