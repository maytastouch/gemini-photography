import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/utils/currency_formatter.dart';

/// Thumb-friendly sticky bottom bar displayed on mobile phones so visitors can
/// always see their selected package total in NAD and jump straight to booking.
class MobileBookingBar extends StatelessComponent {
  const MobileBookingBar({
    required this.packageTitle,
    required this.totalPriceCents,
    super.key,
  });

  final String packageTitle;
  final int totalPriceCents;

  @override
  Component build(BuildContext context) {
    return div(key: const ValueKey('mobile-booking-bar'), classes: 'mobile-booking-bar', [
      div(classes: 'mobile-booking-bar__info', [
        span(classes: 'mobile-booking-bar__pkg', [Component.text(packageTitle)]),
        span(classes: 'mobile-booking-bar__price', [
          Component.text(CurrencyFormatter.formatNad(totalPriceCents)),
          const span(classes: 'mobile-booking-bar__code', [Component.text(' NAD')]),
        ]),
      ]),
      const a(href: '#booking', classes: 'btn btn--accent mobile-booking-bar__cta', [
        Component.text('Book Now'),
      ]),
    ]);
  }
}
