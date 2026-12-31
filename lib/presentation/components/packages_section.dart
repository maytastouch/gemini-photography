import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/asset_registry.dart';
import '../../core/config/brand_config.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/photography_package.dart';
import '../../domain/entities/studio_special.dart';

/// Displays Gemini Photography's curated bookable packages priced in NAD,
/// automatically reflecting any active specials published from the CMS.
class PackagesSection extends StatelessComponent {
  const PackagesSection({
    required this.packages,
    required this.selectedPackageId,
    required this.onSelectPackage,
    this.activeSpecials = const [],
    this.resolveImageSrc,
    super.key,
  });

  final List<PhotographyPackage> packages;
  final String selectedPackageId;
  final void Function(PhotographyPackage package) onSelectPackage;
  final List<StudioSpecial> activeSpecials;
  final String Function(String assetKey)? resolveImageSrc;

  StudioSpecial? _bestSpecialFor(PhotographyPackage pkg) {
    StudioSpecial? best;
    for (final special in activeSpecials) {
      if (special.appliesToPackage(pkg.id)) {
        if (best == null || special.discountPercent > best.discountPercent) {
          best = special;
        }
      }
    }
    return best;
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'packages', classes: 'section-block section-block--warm', [
      div(classes: 'container', [
        const div(classes: 'section-header section-header--center', [
          span(classes: 'eyebrow', [Component.text('CURATED INVESTMENT · NAD')]),
          h2(classes: 'section-title', [Component.text('Photography Packages')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Transparent, all-inclusive collections crafted around natural light, thoughtful '
              'preparation, and archival editing. ${BrandConfig.currencyNote}.',
            ),
          ]),
        ]),
        div(classes: 'packages-grid', [
          for (final pkg in packages) _buildPackageCard(pkg),
        ]),
      ]),
    ]);
  }

  Component _buildPackageCard(PhotographyPackage pkg) {
    final asset = AssetRegistry.resolve(pkg.imageAssetKey);
    final imgSrc = resolveImageSrc?.call(pkg.imageAssetKey) ?? asset.src;
    final isSelected = pkg.id == selectedPackageId;
    final special = _bestSpecialFor(pkg);
    final effectiveCents = special?.applyDiscountCents(pkg.priceCents) ?? pkg.priceCents;

    final cardClasses = [
      'package-card',
      if (pkg.isPopular) 'package-card--featured',
      if (isSelected) 'package-card--selected',
    ].join(' ');

    return article(classes: cardClasses, [
      div(classes: 'package-card__media', [
        img(src: imgSrc, alt: asset.alt, classes: 'package-card__img'),
        if (pkg.isPopular)
          const span(classes: 'package-card__badge', [Component.text('Most Requested')]),
        if (special != null)
          span(classes: 'package-card__promo-badge', [
            Component.text('${special.discountPercent}% OFF · ${special.code}'),
          ]),
      ]),
      div(classes: 'package-card__body', [
        span(classes: 'package-card__category', [Component.text(pkg.category)]),
        h3(classes: 'package-card__title', [Component.text(pkg.title)]),
        p(classes: 'package-card__subtitle', [Component.text(pkg.subtitle)]),
        div(classes: 'package-card__price-row', [
          div(classes: 'package-card__price-group', [
            span(classes: 'package-card__price', [
              Component.text(CurrencyFormatter.formatNad(effectiveCents)),
            ]),
            if (special != null)
              span(classes: 'price-strike', [
                Component.text(CurrencyFormatter.formatNad(pkg.priceCents)),
              ]),
          ]),
          span(classes: 'package-card__meta', [
            Component.text(
              '${DateFormatter.formatDuration(pkg.durationMinutes)} · ${pkg.deliverableCount} photos',
            ),
          ]),
        ]),
        ul(classes: 'package-card__features', [
          for (final feat in pkg.features)
            li(classes: 'package-card__feature', [
              const span(classes: 'package-card__check', [Component.text('✓')]),
              span([Component.text(feat)]),
            ]),
        ]),
        div(classes: 'package-card__footer', [
          a(
            href: '#booking',
            classes: 'btn ${pkg.isPopular ? 'btn--accent' : 'btn--primary'} btn--full',
            key: ValueKey('reserve-${pkg.id}'),
            events: {
              'click': (_) {
                onSelectPackage(pkg);
              },
            },
            [
              Component.text(isSelected ? 'Selected — Continue to Calendar' : 'Select & Reserve'),
            ],
          ),
        ]),
      ]),
    ]);
  }
}
