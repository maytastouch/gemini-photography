import 'package:jaspr/jaspr.dart';

import '../components/cms/cms_dashboard.dart';
import '../state/app_dependencies.dart';

/// Photographer CMS page wrapper.
class CmsPage extends StatelessComponent {
  const CmsPage({
    required this.dependencies,
    required this.onBackToSite,
    super.key,
  });

  final AppDependencies dependencies;
  final VoidCallback onBackToSite;

  @override
  Component build(BuildContext context) {
    return CmsDashboard(
      controller: dependencies.cmsController,
      onBackToSite: onBackToSite,
    );
  }
}
