import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../../../domain/entities/portfolio_item.dart';
import '../../state/cms_controller.dart';

/// Photographer CMS Media Manager for replacing storefront Hero/Package covers
/// and adding, replacing, or removing photos in the public Portfolio Gallery.
class CmsMediaPanel extends StatelessComponent {
  const CmsMediaPanel({required this.controller, super.key});

  final CmsController controller;

  void _handlePickedFile(List<web.File> files, void Function(String url) onUrlReady) {
    if (files.isEmpty) return;
    if (kIsWeb) {
      final objectUrl = web.URL.createObjectURL(files.first);
      onUrlReady(objectUrl);
    }
  }

  @override
  Component build(BuildContext context) {
    final banner = controller.mediaStatusBanner;
    final slots = controller.siteMediaSlots;
    final items = controller.portfolioItems;

    return div(classes: 'cms-stack', [
      if (banner != null)
        div(classes: 'cms-toast', [
          span([Component.text('✓ $banner')]),
        ]),

      // Section 1: Hero & Package Showcase Slots
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('PUBLIC SITE SHOWCASE')]),
        h3(
          styles: Styles(
            fontSize: 26.px,
            margin: Margin.only(top: 4.px, bottom: 6.px),
          ),
          [
            const Component.text('Website Photos & Gallery'),
          ],
        ),
        p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 20.px)), [
          const Component.text(
            'Upload a photo directly from your phone or computer—or swap from your studio library—to '
            'update the Hero and Package covers on the live site immediately.',
          ),
        ]),
        div(classes: 'cms-media-slots-grid', [
          for (final slot in slots) _buildShowcaseSlotCard(slot),
        ]),
      ]),

      // Section 2: Add New Portfolio Photo
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('PORTFOLIO UPLOADER')]),
        h3(
          styles: Styles(
            fontSize: 24.px,
            margin: Margin.only(top: 4.px, bottom: 6.px),
          ),
          [
            const Component.text('Add Photo to Public Portfolio'),
          ],
        ),
        p(classes: 'section-subtitle', styles: Styles(margin: Margin.only(bottom: 18.px)), [
          const Component.text(
            'Choose a photo from your device (or pick a quick sample), label its collection, and '
            'publish it straight to the customer portfolio gallery.',
          ),
        ]),
        div(classes: 'cms-two-col', [
          div(classes: 'cms-upload-box', [
            if (controller.newPhotoSrc.isNotEmpty)
              img(
                src: controller.newPhotoSrc,
                alt: 'New portfolio photo preview',
                classes: 'cms-upload-box__preview',
              )
            else
              const div(classes: 'cms-upload-box__empty', [
                span(classes: 'cms-upload-box__icon', [Component.text('＋')]),
                strong([Component.text('Select a Photo from Device')]),
                span(classes: 'cms-client-email', [
                  Component.text('JPG, PNG, or WebP · Preview appears instantly'),
                ]),
              ]),
            label(classes: 'btn btn--accent btn--full cms-file-trigger', [
              Component.text(
                controller.newPhotoSrc.isEmpty
                    ? 'Choose Photo from Library'
                    : 'Choose a Different Photo',
              ),
              input<List<web.File>>(
                type: InputType.file,
                classes: 'cms-file-input',
                attributes: const {'accept': 'image/*'},
                onChange: (files) => _handlePickedFile(files, controller.setNewPhotoSrc),
              ),
            ]),
            div(classes: 'cms-upload-presets', [
              const span(classes: 'form-label', [Component.text('Or Quick-Pick Sample:')]),
              div(classes: 'cms-preset-strip', [
                for (final preset in controller.studioLibraryPresets.take(5))
                  button(
                    type: ButtonType.button,
                    classes:
                        'cms-preset-thumb ${controller.newPhotoSrc == preset.src ? 'cms-preset-thumb--active' : ''}',
                    onClick: () => controller.setNewPhotoSrc(preset.src),
                    [img(src: preset.src, alt: preset.alt)],
                  ),
              ]),
            ]),
          ]),
          div(classes: 'cms-stack-sm', [
            div(classes: 'form-field', [
              const label(htmlFor: 'media-photo-title', classes: 'form-label', [
                Component.text('Photo Title'),
              ]),
              input<String>(
                id: 'media-photo-title',
                type: InputType.text,
                classes: 'form-input',
                value: controller.newPhotoTitle,
                attributes: const {'placeholder': 'e.g. Desert Sunset Bridal'},
                onInput: controller.setNewPhotoTitle,
              ),
            ]),
            div(classes: 'form-field', [
              const span(classes: 'form-label', [Component.text('Gallery Category')]),
              div(classes: 'cms-chip-grid', [
                for (final cat in PortfolioCategory.values.where((c) => c != PortfolioCategory.all))
                  button(
                    type: ButtonType.button,
                    classes:
                        'cms-chip ${controller.newPhotoCategory == cat ? 'cms-chip--active' : ''}',
                    onClick: () => controller.setNewPhotoCategory(cat),
                    [Component.text(cat.label)],
                  ),
              ]),
            ]),
            div(classes: 'form-field', [
              const label(htmlFor: 'media-photo-location', classes: 'form-label', [
                Component.text('Location'),
              ]),
              input<String>(
                id: 'media-photo-location',
                type: InputType.text,
                classes: 'form-input',
                value: controller.newPhotoLocation,
                attributes: const {'placeholder': 'e.g. Klein Windhoek / Swakopmund'},
                onInput: controller.setNewPhotoLocation,
              ),
            ]),
            div(classes: 'form-field', [
              const label(htmlFor: 'media-photo-caption', classes: 'form-label', [
                Component.text('Short Caption'),
              ]),
              input<String>(
                id: 'media-photo-caption',
                type: InputType.text,
                classes: 'form-input',
                value: controller.newPhotoCaption,
                attributes: const {'placeholder': 'Brief editorial story or lighting note...'},
                onInput: controller.setNewPhotoCaption,
              ),
            ]),
            button(
              key: const ValueKey('cms-add-portfolio-btn'),
              type: ButtonType.button,
              classes: 'btn btn--primary btn--full',
              onClick: controller.addPortfolioPhoto,
              [const Component.text('Publish Photo to Portfolio Gallery')],
            ),
          ]),
        ]),
      ]),

      // Section 3: Existing Portfolio Gallery Manager
      section(classes: 'cms-panel', [
        const span(classes: 'eyebrow', [Component.text('LIVE GALLERY ITEMS')]),
        h3(
          styles: Styles(
            fontSize: 24.px,
            margin: Margin.only(top: 4.px, bottom: 16.px),
          ),
          [
            Component.text('Portfolio Gallery (${items.length} Photos)'),
          ],
        ),
        div(classes: 'cms-media-gallery-grid', [
          for (final item in items) _buildPortfolioManageCard(item),
        ]),
      ]),
    ]);
  }

  Component _buildShowcaseSlotCard(SiteMediaSlot slot) {
    final isPickerOpen = controller.activeLibraryPickerKey == slot.assetKey;

    return article(classes: 'cms-media-card', [
      div(classes: 'cms-media-card__thumb-wrap', [
        img(src: slot.currentSrc, alt: slot.title, classes: 'cms-media-card__thumb'),
        span(classes: 'cms-media-card__ratio', [Component.text(slot.recommendedRatio)]),
        if (slot.hasOverride)
          const span(classes: 'cms-media-card__custom', [Component.text('Updated')]),
      ]),
      div(classes: 'cms-media-card__body', [
        div([
          strong(classes: 'cms-client-name', [Component.text(slot.title)]),
          div(classes: 'cms-client-email', [Component.text(slot.subtitle)]),
        ]),
        div(classes: 'cms-media-card__actions', [
          label(classes: 'btn btn--primary btn--sm cms-file-trigger', [
            const Component.text('Upload Photo'),
            input<List<web.File>>(
              type: InputType.file,
              classes: 'cms-file-input',
              attributes: const {'accept': 'image/*'},
              onChange: (files) => _handlePickedFile(
                files,
                (url) => controller.replaceSiteImage(slot.assetKey, url),
              ),
            ),
          ]),
          button(
            key: ValueKey('cms-library-toggle-${slot.assetKey}'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm',
            onClick: () => controller.toggleLibraryPicker(slot.assetKey),
            [Component.text(isPickerOpen ? 'Hide Library' : 'Swap')],
          ),
          if (slot.hasOverride)
            button(
              key: ValueKey('cms-reset-slot-${slot.assetKey}'),
              type: ButtonType.button,
              classes: 'btn btn--outline btn--sm',
              onClick: () => controller.resetSiteImage(slot.assetKey),
              [const Component.text('Reset')],
            ),
        ]),
        if (isPickerOpen)
          div(classes: 'cms-preset-strip', [
            for (final preset in controller.studioLibraryPresets)
              button(
                type: ButtonType.button,
                classes:
                    'cms-preset-thumb ${slot.currentSrc == preset.src ? 'cms-preset-thumb--active' : ''}',
                onClick: () => controller.replaceSiteImage(slot.assetKey, preset.src),
                [img(src: preset.src, alt: preset.alt)],
              ),
          ]),
      ]),
    ]);
  }

  Component _buildPortfolioManageCard(PortfolioItem item) {
    final src = controller.resolvePortfolioImageSrc(item);
    final isPickerOpen = controller.activeLibraryPickerKey == item.id;

    return article(classes: 'cms-media-card', [
      div(classes: 'cms-media-card__thumb-wrap', [
        img(src: src, alt: item.title, classes: 'cms-media-card__thumb'),
        span(classes: 'cms-media-card__ratio', [Component.text(item.category.label)]),
      ]),
      div(classes: 'cms-media-card__body', [
        div([
          strong(classes: 'cms-client-name', [Component.text(item.title)]),
          div(classes: 'cms-client-email', [Component.text('${item.location} · ${item.year}')]),
        ]),
        div(classes: 'cms-media-card__actions', [
          label(classes: 'btn btn--outline btn--sm cms-file-trigger', [
            const Component.text('Replace'),
            input<List<web.File>>(
              type: InputType.file,
              classes: 'cms-file-input',
              attributes: const {'accept': 'image/*'},
              onChange: (files) => _handlePickedFile(
                files,
                (url) => controller.replacePortfolioPhoto(item.id, url),
              ),
            ),
          ]),
          button(
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm',
            onClick: () => controller.toggleLibraryPicker(item.id),
            [Component.text(isPickerOpen ? 'Close' : 'Swap')],
          ),
          button(
            key: ValueKey('cms-remove-portfolio-${item.id}'),
            type: ButtonType.button,
            classes: 'btn btn--outline btn--sm',
            onClick: () => controller.removePortfolioPhoto(item.id),
            [const Component.text('Remove')],
          ),
        ]),
        if (isPickerOpen)
          div(classes: 'cms-preset-strip', [
            for (final preset in controller.studioLibraryPresets)
              button(
                type: ButtonType.button,
                classes: 'cms-preset-thumb ${src == preset.src ? 'cms-preset-thumb--active' : ''}',
                onClick: () => controller.replacePortfolioPhoto(item.id, preset.src),
                [img(src: preset.src, alt: preset.alt)],
              ),
          ]),
      ]),
    ]);
  }
}
