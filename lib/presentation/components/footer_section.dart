import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/brand_config.dart';

/// Minimal warm-obsidian editorial footer with studio contact & CMS entry.
class StorefrontFooter extends StatelessComponent {
  const StorefrontFooter({required this.onOpenCms, super.key});

  final VoidCallback onOpenCms;

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      div(classes: 'container', [
        div(classes: 'footer-grid', [
          div([
            h3(styles: Styles(fontSize: 28.px, color: const Color('#F6F1EA')), [
              const Component.text(BrandConfig.studioName),
            ]),
            p(
              classes: 'footer-text',
              styles: Styles(
                margin: Margin.only(top: 12.px),
                maxWidth: 360.px,
              ),
              [const Component.text(BrandConfig.tagline)],
            ),
            p(
              classes: 'footer-text',
              styles: Styles(margin: Margin.only(top: 10.px)),
              [const Component.text(BrandConfig.studioAddress)],
            ),
          ]),
          const div([
            div(classes: 'footer-heading', [Component.text('Studio & Booking')]),
            p(classes: 'footer-text', [Component.text(BrandConfig.contactEmail)]),
            p(classes: 'footer-text', [Component.text(BrandConfig.contactPhone)]),
            p(classes: 'footer-text', [Component.text(BrandConfig.studioHoursSummary)]),
          ]),
          div([
            const div(classes: 'footer-heading', [Component.text('Photographer Portal')]),
            const p(classes: 'footer-text', [
              Component.text(
                'Manage incoming bookings, confirm dates, and inspect client briefs in the studio dashboard.',
              ),
            ]),
            div(styles: Styles(margin: Margin.only(top: 16.px)), [
              button(
                type: ButtonType.button,
                classes: 'btn btn--accent btn--sm',
                onClick: onOpenCms,
                [const Component.text('Open Photographer CMS →')],
              ),
            ]),
          ]),
        ]),
        const div(classes: 'footer-bottom', [
          span([Component.text('© ${BrandConfig.studioName}. All rights reserved.')]),
          span([
            Component.text(
              'Asset-ready scaffolding · Replace visuals in lib/core/config/asset_registry.dart',
            ),
          ]),
        ]),
      ]),
    ]);
  }
}
