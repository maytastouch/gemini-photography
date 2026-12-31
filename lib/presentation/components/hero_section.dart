import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/asset_registry.dart';
import '../../core/config/brand_config.dart';

/// Editorial asymmetric hero showcasing Gemini Photography's studio identity.
class HeroSection extends StatelessComponent {
  const HeroSection({
    this.heroImageSrc,
    this.acceptingBookings = true,
    this.depositPercentage = BrandConfig.depositPercentage,
    super.key,
  });

  final String? heroImageSrc;
  final bool acceptingBookings;
  final int depositPercentage;

  @override
  Component build(BuildContext context) {
    const heroAsset = AssetRegistry.heroPrimary;

    return section(id: 'top', classes: 'hero', [
      div(classes: 'container hero__grid', [
        div(classes: 'hero__content', [
          const span(classes: 'eyebrow', [Component.text(BrandConfig.heroEyebrow)]),
          const h1(classes: 'hero__headline', [Component.text(BrandConfig.heroHeadline)]),
          const p(classes: 'hero__subheadline', [Component.text(BrandConfig.heroSubheadline)]),
          const div(classes: 'hero__cta-row', [
            a(href: '#booking', classes: 'btn btn--primary', [
              Component.text('Book a Session'),
            ]),
            a(href: '#packages', classes: 'btn btn--outline', [
              Component.text('Explore Packages'),
            ]),
          ]),
          div(classes: 'hero__metrics', [
            const div([
              div(classes: 'hero__metric-val', [Component.text('140+')]),
              div(classes: 'hero__metric-label', [Component.text('Editorial & Lifestyle Shoots')]),
            ]),
            const div([
              div(classes: 'hero__metric-val', [Component.text('7–14d')]),
              div(classes: 'hero__metric-label', [Component.text('Curated Gallery Delivery')]),
            ]),
            div([
              div(classes: 'hero__metric-val', [Component.text('$depositPercentage%')]),
              const div(classes: 'hero__metric-label', [Component.text('Retainer to Lock Date')]),
            ]),
          ]),
        ]),
        div(classes: 'hero__media-wrap', [
          div(classes: 'hero__frame', [
            img(
              src: heroImageSrc ?? heroAsset.src,
              alt: heroAsset.alt,
              classes: 'hero__img',
            ),
          ]),
          div(classes: 'hero__floating-card', [
            div(classes: 'hero__floating-status', [
              span(
                classes: acceptingBookings ? 'status-dot' : 'status-dot status-dot--waitlist',
                [],
              ),
              Component.text(
                acceptingBookings ? 'Now Booking Upcoming Season' : 'Waitlist Only — Limited Dates',
              ),
            ]),
            const div(classes: 'hero__floating-sub', [
              Component.text(BrandConfig.studioLocation),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
