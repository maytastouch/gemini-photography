import 'package:gemini_photography/presentation/components/navbar.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('StorefrontNavbar (Mobile Menu)', () {
    testComponents('toggles mobile navigation drawer open and closed', (tester) async {
      var cmsOpened = 0;

      tester.pumpComponent(
        StorefrontNavbar(
          pendingBookingsCount: 2,
          onOpenCms: () => cmsOpened++,
        ),
      );

      expect(find.byKey(const ValueKey('mobile-nav-drawer')), findsNothing);

      // Open mobile drawer
      await tester.click(find.byKey(const ValueKey('mobile-menu-toggle')));
      expect(find.byKey(const ValueKey('mobile-nav-drawer')), findsOneComponent);

      // Open Studio CMS from mobile drawer
      await tester.click(find.byKey(const ValueKey('mobile-drawer-open-cms')));
      expect(cmsOpened, equals(1));
      expect(find.byKey(const ValueKey('mobile-nav-drawer')), findsNothing);
    });
  });
}
