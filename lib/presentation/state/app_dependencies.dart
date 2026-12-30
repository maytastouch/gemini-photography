import '../../data/datasources/mock_studio_seed.dart';
import '../../data/repositories/in_memory_booking_repository.dart';
import '../../data/repositories/in_memory_package_repository.dart';
import '../../data/repositories/in_memory_studio_content_repository.dart';
import '../../domain/entities/faq_item.dart';
import '../../domain/entities/testimonial.dart';
import '../../domain/usecases/create_booking.dart';
import '../../domain/usecases/filter_portfolio.dart';
import '../../domain/usecases/get_available_slots.dart';
import '../../domain/usecases/update_booking_status.dart';
import 'booking_controller.dart';
import 'cms_controller.dart';
import 'portfolio_controller.dart';

/// Composition root wiring Clean Architecture layers together.
///
/// When a backend/CMS API is ready later, swap the repository implementations
/// here while keeping all use cases, controllers, and UI components unchanged.
class AppDependencies {
  AppDependencies._({
    required this.bookingRepository,
    required this.packageRepository,
    required this.studioContentRepository,
    required this.bookingController,
    required this.portfolioController,
    required this.cmsController,
  }) {
    // Keep storefront availability and CMS dashboard automatically in sync.
    bookingRepository.addListener(() {
      bookingController.refreshExternalChanges();
      cmsController.refreshExternalChanges();
    });
  }

  factory AppDependencies.seeded({DateTime Function()? clock}) {
    final nowFn = clock ?? DateTime.now;
    final bookingRepo = InMemoryBookingRepository(
      initialBookings: MockStudioSeed.initialBookings(referenceDate: nowFn()),
    );
    final packageRepo = InMemoryPackageRepository(packages: MockStudioSeed.packages);
    final contentRepo = InMemoryStudioContentRepository(
      portfolioItems: MockStudioSeed.portfolioItems,
      testimonials: MockStudioSeed.testimonials,
      faqItems: MockStudioSeed.faqItems,
    );

    final getAvailableSlots = GetAvailableSlots(
      bookingRepository: bookingRepo,
      clock: nowFn,
    );
    final createBooking = CreateBooking(
      bookingRepository: bookingRepo,
      getAvailableSlots: getAvailableSlots,
      clock: nowFn,
    );
    final updateBookingStatus = UpdateBookingStatus(bookingRepository: bookingRepo);

    return AppDependencies._(
      bookingRepository: bookingRepo,
      packageRepository: packageRepo,
      studioContentRepository: contentRepo,
      bookingController: BookingController(
        packageRepository: packageRepo,
        getAvailableSlots: getAvailableSlots,
        createBooking: createBooking,
        clock: nowFn,
      ),
      portfolioController: PortfolioController(
        contentRepository: contentRepo,
        filterPortfolio: const FilterPortfolio(),
      ),
      cmsController: CmsController(
        bookingRepository: bookingRepo,
        updateBookingStatus: updateBookingStatus,
        clock: nowFn,
      ),
    );
  }

  final InMemoryBookingRepository bookingRepository;
  final InMemoryPackageRepository packageRepository;
  final InMemoryStudioContentRepository studioContentRepository;

  final BookingController bookingController;
  final PortfolioController portfolioController;
  final CmsController cmsController;

  List<Testimonial> get testimonials => studioContentRepository.getTestimonials();
  List<FaqItem> get faqItems => studioContentRepository.getFaqItems();
}
