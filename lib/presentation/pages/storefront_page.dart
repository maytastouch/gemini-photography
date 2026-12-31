import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/asset_registry.dart';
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
    final activeSpecials = booking.activeSpecials;
    final settings = booking.studioSettings;

    return div(classes: 'storefront-shell', [
      StorefrontNavbar(
        pendingBookingsCount: deps.cmsController.stats.pendingCount,
        onOpenCms: component.onOpenCms,
      ),
      if (activeSpecials.isNotEmpty)
        div(classes: 'promo-banner', [
          div(classes: 'container promo-banner__inner', [
            span([
              Component.text(
                '✦ ${activeSpecials.first.title} · ${activeSpecials.first.discountPercent}% OFF '
                '(${activeSpecials.first.code}) — ${activeSpecials.first.validUntilLabel}',
              ),
            ]),
            const a(href: '#packages', classes: 'promo-banner__link', [
              Component.text('View Offer →'),
            ]),
          ]),
        ]),
      main_([
        HeroSection(
          heroImageSrc: deps.studioContentRepository.resolveImageSrc(AssetRegistry.heroPrimary.key),
          acceptingBookings: settings.acceptingBookings,
          depositPercentage: settings.depositPercentage,
        ),
        PackagesSection(
          packages: booking.visiblePackages,
          selectedPackageId: booking.selectedPackage.id,
          activeSpecials: activeSpecials,
          resolveImageSrc: deps.studioContentRepository.resolveImageSrc,
          onSelectPackage: booking.selectPackage,
        ),
        BookingSection(
          controller: booking,
          resolveImageSrc: deps.studioContentRepository.resolveImageSrc,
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
