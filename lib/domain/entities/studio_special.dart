/// Promotional discount or seasonal special managed from the photographer CMS
/// and reflected live on the customer storefront.
class StudioSpecial {
  const StudioSpecial({
    required this.id,
    required this.title,
    required this.code,
    required this.discountPercent,
    required this.validUntilLabel,
    required this.isActive,
    this.targetPackageId,
  });

  final String id;
  final String title;
  final String code;
  final int discountPercent;
  final String validUntilLabel;
  final bool isActive;

  /// When `null`, this special applies to every photography package.
  final String? targetPackageId;

  bool appliesToPackage(String packageId) {
    if (!isActive) return false;
    return targetPackageId == null || targetPackageId == packageId;
  }

  /// Returns the discounted price in cents after applying [discountPercent].
  int applyDiscountCents(int originalCents) {
    final clamped = discountPercent.clamp(0, 90);
    final discountAmount = (originalCents * clamped / 100).round();
    return originalCents - discountAmount;
  }

  StudioSpecial copyWith({
    bool? isActive,
    String? title,
    int? discountPercent,
    String? validUntilLabel,
  }) {
    return StudioSpecial(
      id: id,
      title: title ?? this.title,
      code: code,
      discountPercent: discountPercent ?? this.discountPercent,
      validUntilLabel: validUntilLabel ?? this.validUntilLabel,
      isActive: isActive ?? this.isActive,
      targetPackageId: targetPackageId,
    );
  }
}
