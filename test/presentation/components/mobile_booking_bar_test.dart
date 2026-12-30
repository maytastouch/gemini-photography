import 'package:gemini_photography/presentation/components/mobile_booking_bar.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('MobileBookingBar', () {
    testComponents('renders selected package name, NAD total, and Reserve CTA', (tester) async {
      tester.pumpComponent(
        const MobileBookingBar(
          packageTitle: 'Signature Lifestyle Story',
          totalPriceCents: 550000,
        ),
      );

      expect(find.byKey(const ValueKey('mobile-booking-bar')), findsOneComponent);
      expect(find.text('Signature Lifestyle Story'), findsOneComponent);
      expect(find.text('N\$5,500'), findsOneComponent);
      expect(find.text('Book Now'), findsOneComponent);
    });
  });
}
