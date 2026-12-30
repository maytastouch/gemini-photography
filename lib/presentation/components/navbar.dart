import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/config/brand_config.dart';

/// Sticky editorial navigation header with a responsive mobile drawer menu.
class StorefrontNavbar extends StatefulComponent {
  const StorefrontNavbar({
    required this.pendingBookingsCount,
    required this.onOpenCms,
    super.key,
  });

  final int pendingBookingsCount;
  final VoidCallback onOpenCms;

  @override
  State<StorefrontNavbar> createState() => _StorefrontNavbarState();
}

class _StorefrontNavbarState extends State<StorefrontNavbar> {
  bool _mobileMenuOpen = false;

  void _toggleMobileMenu() {
    setState(() {
      _mobileMenuOpen = !_mobileMenuOpen;
    });
  }

  void _closeMobileMenu() {
    if (!_mobileMenuOpen) return;
    setState(() {
      _mobileMenuOpen = false;
    });
  }

  void _handleOpenCmsFromDrawer() {
    _closeMobileMenu();
    component.onOpenCms();
  }

  @override
  Component build(BuildContext context) {
    return header(classes: 'site-header', [
      div(classes: 'container site-header__inner', [
        const a(href: '#top', classes: 'brand-lockup', [
          span(classes: 'brand-monogram', [Component.text(BrandConfig.monogram)]),
          span(classes: 'brand-name', [Component.text(BrandConfig.studioName)]),
        ]),
        const nav(
          classes: 'nav-links',
          attributes: {'aria-label': 'Primary'},
          [
            a(href: '#packages', classes: 'nav-link', [Component.text('Packages')]),
            a(href: '#booking', classes: 'nav-link', [Component.text('Book Online')]),
            a(href: '#portfolio', classes: 'nav-link', [Component.text('Portfolio')]),
            a(href: '#stories', classes: 'nav-link', [Component.text('Client Stories')]),
            a(href: '#faq', classes: 'nav-link', [Component.text('FAQ')]),
          ],
        ),
        div(classes: 'nav-actions', [
          button(
            key: const ValueKey('nav-open-cms'),
            type: ButtonType.button,
            classes: 'cms-pill nav-desktop-only',
            onClick: component.onOpenCms,
            [
              const Component.text('Studio CMS'),
              if (component.pendingBookingsCount > 0)
                span(classes: 'cms-pill__badge', [
                  Component.text('${component.pendingBookingsCount}'),
                ]),
            ],
          ),
          const a(href: '#booking', classes: 'btn btn--primary btn--sm nav-desktop-only', [
            Component.text('Reserve Date'),
          ]),
          button(
            key: const ValueKey('mobile-menu-toggle'),
            type: ButtonType.button,
            classes: 'mobile-menu-btn',
            attributes: {
              'aria-label': _mobileMenuOpen ? 'Close menu' : 'Open menu',
              'aria-expanded': _mobileMenuOpen ? 'true' : 'false',
            },
            onClick: _toggleMobileMenu,
            [Component.text(_mobileMenuOpen ? '✕' : '☰')],
          ),
        ]),
      ]),
      if (_mobileMenuOpen)
        nav(
          key: const ValueKey('mobile-nav-drawer'),
          classes: 'mobile-nav-drawer',
          attributes: {'aria-label': 'Mobile Navigation'},
          [
            div(classes: 'container mobile-nav-drawer__inner', [
              _mobileLink('#packages', 'Packages & Rates (NAD)'),
              _mobileLink('#booking', 'Reserve a Date & Time'),
              _mobileLink('#portfolio', 'Portfolio Gallery'),
              _mobileLink('#stories', 'Client Stories'),
              _mobileLink('#faq', 'Frequently Asked Questions'),
              div(classes: 'mobile-nav-drawer__footer', [
                button(
                  key: const ValueKey('mobile-drawer-open-cms'),
                  type: ButtonType.button,
                  classes: 'btn btn--outline btn--full',
                  onClick: _handleOpenCmsFromDrawer,
                  [
                    const Component.text('Open Photographer CMS'),
                    if (component.pendingBookingsCount > 0)
                      span(classes: 'cms-pill__badge', [
                        Component.text('${component.pendingBookingsCount}'),
                      ]),
                  ],
                ),
                a(
                  href: '#booking',
                  classes: 'btn btn--accent btn--full',
                  events: {'click': (_) => _closeMobileMenu()},
                  [const Component.text('Book Your Session')],
                ),
              ]),
            ]),
          ],
        ),
    ]);
  }

  Component _mobileLink(String href, String labelText) {
    return a(
      href: href,
      classes: 'mobile-nav-link',
      events: {'click': (_) => _closeMobileMenu()},
      [Component.text(labelText)],
    );
  }
}
