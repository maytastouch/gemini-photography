import '../entities/faq_item.dart';
import '../entities/portfolio_item.dart';
import '../entities/testimonial.dart';

/// Contract for editorial content (portfolio gallery, testimonials, FAQs).
abstract interface class StudioContentRepository {
  List<PortfolioItem> getPortfolioItems();
  List<Testimonial> getTestimonials();
  List<FaqItem> getFaqItems();
}
