import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/booking_section.dart';
import '../components/faq_section.dart';
import '../components/footer_section.dart';
import '../components/hero_section.dart';
import '../components/mobile_booking_bar.dart';
import '../components/navbar.dart';
import '../components/packages_section.dart';
import '../components/portfolio_section.dart';
import '../components/testimonials_section.dart';
import '../state/app_dependencies.dart';

/// Complete customer-facing editorial storefront page for Gemini Photography.
class StorefrontPage extends StatefulComponent {
  const StorefrontPage({
    required this.dependencies,
    required this.onOpenCms,
    super.key,
  });

  final AppDependencies dependencies;
  final VoidCallback onOpenCms;

  @override
  State<StorefrontPage> createState() => _StorefrontPageState();
}

class _StorefrontPageState extends State<StorefrontPage> {
  void _onStateChanged() => setState(() {});

  @override
  void initState() {
    super.initState();
    component.dependencies.bookingController.addListener(_onStateChanged);
    component.dependencies.cmsController.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    component.dependencies.bookingController.removeListener(_onStateChanged);
    component.dependencies.cmsController.removeListener(_onStateChanged);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final deps = component.dependencies;
    final booking = deps.bookingController;

    return div(classes: 'storefront-shell', [
      StorefrontNavbar(
        pendingBookingsCount: deps.cmsController.stats.pendingCount,
        onOpenCms: component.onOpenCms,
      ),
      main_([
        const HeroSection(),
        PackagesSection(
          packages: booking.packages,
          selectedPackageId: booking.selectedPackage.id,
          onSelectPackage: booking.selectPackage,
        ),
        BookingSection(
          controller: booking,
          onOpenCms: component.onOpenCms,
        ),
        PortfolioSection(controller: deps.portfolioController),
        TestimonialsSection(testimonials: deps.testimonials),
        FaqSection(items: deps.faqItems),
      ]),
      StorefrontFooter(onOpenCms: component.onOpenCms),
      if (booking.confirmedBooking == null)
        MobileBookingBar(
          packageTitle: booking.selectedPackage.title,
          totalPriceCents: booking.totalPriceCents,
        ),
    ]);
  }
}
