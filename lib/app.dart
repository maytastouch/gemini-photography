import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'core/theme/global_styles.dart';
import 'presentation/pages/cms_page.dart';
import 'presentation/pages/storefront_page.dart';
import 'presentation/state/app_dependencies.dart';

/// Top-level surface mode toggled between the public editorial storefront
/// and the internal photographer CMS dashboard.
enum AppSurface {
  storefront,
  cms,
}

/// Root Jaspr component for Gemini Photography.
class App extends StatefulComponent {
  const App({
    this.dependencies,
    this.initialSurface = AppSurface.storefront,
    super.key,
  });

  final AppDependencies? dependencies;
  final AppSurface initialSurface;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final AppDependencies _dependencies;
  late AppSurface _surface;

  @override
  void initState() {
    super.initState();
    _dependencies = component.dependencies ?? AppDependencies.seeded();
    _surface = component.initialSurface;
  }

  void _switchSurface(AppSurface surface) {
    if (_surface == surface) return;
    setState(() {
      _surface = surface;
    });
  }

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      Style(styles: globalStyles),
      switch (_surface) {
        AppSurface.storefront => StorefrontPage(
          dependencies: _dependencies,
          onOpenCms: () => _switchSurface(AppSurface.cms),
        ),
        AppSurface.cms => CmsPage(
          dependencies: _dependencies,
          onBackToSite: () => _switchSurface(AppSurface.storefront),
        ),
      },
    ]);
  }
}
