import 'package:gemini_photography/app.dart';
import 'package:gemini_photography/presentation/state/app_dependencies.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('App Storefront <-> Photographer CMS Integration', () {
    testComponents('new customer booking appears immediately in Photographer CMS', (tester) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));

      tester.pumpComponent(App(dependencies: deps));

      // Customer submits a booking on the storefront
      deps.bookingController.setClientName('Zara Mensah');
      deps.bookingController.setClientEmail('zara.mensah@example.com');
      deps.bookingController.setClientPhone('+1 555 777 8899');
      deps.bookingController.setLocationNotes('Botanical greenhouse editorial');

      await tester.click(find.byKey(const ValueKey('booking-submit-btn')));
      expect(find.text('Session Request Received'), findsOneComponent);

      // Navigate into Studio CMS from the confirmation receipt
      await tester.click(find.byKey(const ValueKey('confirmation-open-cms')));
      expect(find.text('Studio Overview'), findsOneComponent);
      expect(find.text('Zara Mensah'), findsOneComponent);
    });
  });
}
