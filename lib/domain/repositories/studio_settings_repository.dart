import '../entities/blocked_date.dart';
import '../entities/studio_settings.dart';
import '../entities/studio_special.dart';

/// Contract for managing photographer specials, blackout dates, and studio policies.
abstract interface class StudioSettingsRepository {
  List<StudioSpecial> getSpecials();
  StudioSpecial addSpecial(StudioSpecial special);
  StudioSpecial toggleSpecial(String specialId);
  void removeSpecial(String specialId);

  List<BlockedDate> getBlockedDates();
  BlockedDate? getBlockedDate(DateTime date);
  bool isDateBlocked(DateTime date);
  void blockDate(DateTime date, {required String reason});
  void unblockDate(DateTime date);

  StudioSettings getSettings();
  void updateSettings(StudioSettings settings);
}
