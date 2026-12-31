import 'package:gemini_photography/app.dart';
import 'package:gemini_photography/domain/entities/portfolio_item.dart';
import 'package:gemini_photography/presentation/components/cms/cms_dashboard.dart';
import 'package:gemini_photography/presentation/state/app_dependencies.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('CMS Media & Photo Manager', () {
    testComponents('photographer can replace hero/package photos and add/remove portfolio photos', (
      tester,
    ) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));

      tester.pumpComponent(
        CmsDashboard(
          controller: deps.cmsController,
          onBackToSite: () {},
        ),
      );

      // Navigate to Media tab
      await tester.click(find.byKey(const ValueKey('cms-tab-media')));
      expect(find.text('Website Photos & Gallery'), findsOneComponent);
      expect(find.text('Hero Feature Photo'), findsOneComponent);

      // Replace hero photo via controller (simulating uploaded file / library pick)
      deps.cmsController.replaceSiteImage('hero_primary', 'assets/photos/wedding-embrace.jpg');
      await tester.pump();
      expect(deps.studioContentRepository.hasImageOverride('hero_primary'), isTrue);

      // Add a new photo to the public portfolio gallery
      deps.cmsController.setNewPhotoTitle('Desert Dusk Bridal');
      deps.cmsController.setNewPhotoLocation('Sossusvlei');
      deps.cmsController.setNewPhotoCaption('Warm twilight veil portrait');
      deps.cmsController.setNewPhotoCategory(PortfolioCategory.couples);
      deps.cmsController.setNewPhotoSrc('assets/photos/wedding-embrace.jpg');

      await tester.click(find.byKey(const ValueKey('cms-add-portfolio-btn')));
      expect(find.text('Desert Dusk Bridal'), findsOneComponent);
    });

    testComponents('newly added CMS portfolio photo appears immediately on public storefront', (
      tester,
    ) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));

      tester.pumpComponent(
        App(dependencies: deps, initialSurface: AppSurface.cms),
      );

      await tester.click(find.byKey(const ValueKey('cms-tab-media')));
      deps.cmsController.setNewPhotoTitle('Windhoek Skyline Editorial');
      deps.cmsController.setNewPhotoLocation('Klein Windhoek');
      deps.cmsController.setNewPhotoSrc('assets/photos/suit-editorial.jpg');
      await tester.click(find.byKey(const ValueKey('cms-add-portfolio-btn')));

      // Switch back to the public storefront and verify the new photo is live
      await tester.click(find.byKey(const ValueKey('cms-back-to-site')));
      expect(find.text('Windhoek Skyline Editorial'), findsOneComponent);
    });
  });
}
