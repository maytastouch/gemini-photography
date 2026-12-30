import '../../core/config/brand_config.dart';

/// Studio-wide booking policies and live storefront controls managed in the CMS.
class StudioSettings {
  const StudioSettings({
    this.acceptingBookings = true,
    this.depositPercentage = BrandConfig.depositPercentage,
    this.closedWeekdays = const {DateTime.sunday},
    this.hiddenPackageIds = const {},
    this.waitlistBannerNote = 'Booking next month — limited studio dates remaining.',
  });

  final bool acceptingBookings;
  final int depositPercentage;
  final Set<int> closedWeekdays;
  final Set<String> hiddenPackageIds;
  final String waitlistBannerNote;

  StudioSettings copyWith({
    bool? acceptingBookings,
    int? depositPercentage,
    Set<int>? closedWeekdays,
    Set<String>? hiddenPackageIds,
    String? waitlistBannerNote,
  }) {
    return StudioSettings(
      acceptingBookings: acceptingBookings ?? this.acceptingBookings,
      depositPercentage: depositPercentage ?? this.depositPercentage,
      closedWeekdays: closedWeekdays ?? this.closedWeekdays,
      hiddenPackageIds: hiddenPackageIds ?? this.hiddenPackageIds,
      waitlistBannerNote: waitlistBannerNote ?? this.waitlistBannerNote,
    );
  }
}
