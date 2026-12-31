import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/asset_registry.dart';
import '../../domain/entities/portfolio_item.dart';
import '../state/portfolio_controller.dart';

/// Filterable editorial portfolio gallery with an interactive lightbox viewer.
class PortfolioSection extends StatefulComponent {
  const PortfolioSection({required this.controller, super.key});

  final PortfolioController controller;

  @override
  State<PortfolioSection> createState() => _PortfolioSectionState();
}

class _PortfolioSectionState extends State<PortfolioSection> {
  void _onStateChanged() => setState(() {});

  @override
  void initState() {
    super.initState();
    component.controller.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    component.controller.removeListener(_onStateChanged);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final controller = component.controller;
    final activeItem = controller.activeLightboxItem;

    return section(id: 'portfolio', classes: 'section-block section-block--warm', [
      div(classes: 'container', [
        const div(classes: 'section-header', [
          span(classes: 'eyebrow', [Component.text('SELECTED ARCHIVE')]),
          h2(classes: 'section-title', [Component.text('Recent Stories & Studies')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Explore recent portraits, editorial sessions, and couples stories captured by '
              'Gemini Photography. Filter by collection or tap any image for full-frame lightbox view.',
            ),
          ]),
        ]),
        div(classes: 'filter-bar', [
          for (final category in PortfolioCategory.values)
            button(
              key: ValueKey('portfolio-filter-${category.name}'),
              type: ButtonType.button,
              classes:
                  'filter-pill ${controller.selectedCategory == category ? 'filter-pill--active' : ''}',
              onClick: () => controller.selectCategory(category),
              [Component.text(category.label)],
            ),
        ]),
        div(classes: 'portfolio-grid', [
          for (final item in controller.filteredItems) _buildCard(item, controller),
        ]),
      ]),
      if (activeItem != null) _buildLightbox(activeItem, controller),
    ]);
  }

  Component _buildCard(PortfolioItem item, PortfolioController controller) {
    final asset = AssetRegistry.resolve(item.imageAssetKey);
    final src = controller.resolveImageSrc(item);
    return button(
      key: ValueKey('portfolio-card-${item.id}'),
      type: ButtonType.button,
      classes: 'portfolio-card',
      onClick: () => controller.openLightbox(item),
      [
        img(
          src: src,
          alt: item.title.isNotEmpty ? item.title : asset.alt,
          classes: 'portfolio-card__img',
        ),
        div(classes: 'portfolio-card__meta', [
          div(classes: 'portfolio-card__title', [Component.text(item.title)]),
          div(classes: 'portfolio-card__sub', [
            Component.text('${item.category.label} · ${item.location} · ${item.year}'),
          ]),
        ]),
      ],
    );
  }

  Component _buildLightbox(PortfolioItem item, PortfolioController controller) {
    final asset = AssetRegistry.resolve(item.imageAssetKey);
    final src = controller.resolveImageSrc(item);
    final index = (controller.activeLightboxIndex ?? 0) + 1;
    final total = controller.filteredItems.length;

    return div(
      key: const ValueKey('portfolio-lightbox'),
      classes: 'lightbox-backdrop',
      [
        div(classes: 'lightbox-dialog', [
          div(classes: 'lightbox-media', [
            img(
              src: src,
              alt: item.title.isNotEmpty ? item.title : asset.alt,
              classes: 'lightbox-img',
            ),
          ]),
          div(classes: 'lightbox-info', [
            div([
              span(classes: 'eyebrow', [
                Component.text('${item.category.label} · FRAME $index OF $total'),
              ]),
              h3(
                styles: Styles(
                  fontSize: 32.px,
                  margin: Margin.only(top: 10.px, bottom: 12.px),
                ),
                [
                  Component.text(item.title),
                ],
              ),
              p(classes: 'section-subtitle', [Component.text(item.caption)]),
              div(styles: Styles(margin: Margin.only(top: 20.px)), [
                const div(classes: 'form-label', [Component.text('Location & Year')]),
                p([Component.text('${item.location} · ${item.year}')]),
              ]),
            ]),
            div(classes: 'lightbox-controls', [
              div(styles: Styles(display: Display.flex, gap: Gap.all(8.px)), [
                button(
                  key: const ValueKey('lightbox-prev'),
                  type: ButtonType.button,
                  classes: 'btn btn--outline btn--sm',
                  onClick: controller.previousLightboxItem,
                  [const Component.text('← Prev')],
                ),
                button(
                  key: const ValueKey('lightbox-next'),
                  type: ButtonType.button,
                  classes: 'btn btn--outline btn--sm',
                  onClick: controller.nextLightboxItem,
                  [const Component.text('Next →')],
                ),
              ]),
              button(
                key: const ValueKey('lightbox-close'),
                type: ButtonType.button,
                classes: 'btn btn--primary btn--sm',
                onClick: controller.closeLightbox,
                [const Component.text('Close')],
              ),
            ]),
          ]),
        ]),
      ],
    );
  }
}
