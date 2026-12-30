/// An optional enhancement a client can attach to a photography package.
class PackageAddOn {
  const PackageAddOn({
    required this.id,
    required this.title,
    required this.priceCents,
    this.description = '',
  });

  final String id;
  final String title;
  final int priceCents;
  final String description;
}

/// Core domain model representing a bookable photography package.
class PhotographyPackage {
  const PhotographyPackage({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.priceCents,
    required this.durationMinutes,
    required this.deliverableCount,
    required this.turnaroundDays,
    required this.features,
    required this.imageAssetKey,
    this.isPopular = false,
    this.addOns = const [],
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final int priceCents;
  final int durationMinutes;
  final int deliverableCount;
  final int turnaroundDays;
  final List<String> features;
  final String imageAssetKey;
  final bool isPopular;
  final List<PackageAddOn> addOns;

  /// Computes total price including any selected add-on IDs.
  int calculateTotalCents(Iterable<String> selectedAddOnIds) {
    final selectedSet = selectedAddOnIds.toSet();
    var total = priceCents;
    for (final addOn in addOns) {
      if (selectedSet.contains(addOn.id)) {
        total += addOn.priceCents;
      }
    }
    return total;
  }
}
