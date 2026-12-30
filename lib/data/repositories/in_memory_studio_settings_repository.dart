import '../../core/utils/date_formatter.dart';
import '../../domain/entities/blocked_date.dart';
import '../../domain/entities/studio_settings.dart';
import '../../domain/entities/studio_special.dart';
import '../../domain/repositories/studio_settings_repository.dart';

/// Reactive in-memory repository for studio specials, blackout dates, and settings.
class InMemoryStudioSettingsRepository implements StudioSettingsRepository {
  InMemoryStudioSettingsRepository({
    List<StudioSpecial>? initialSpecials,
    List<BlockedDate>? initialBlockedDates,
    StudioSettings? initialSettings,
  }) : _specials = List<StudioSpecial>.from(initialSpecials ?? const []),
       _blockedDates = {
         for (final entry in initialBlockedDates ?? const <BlockedDate>[])
           DateFormatter.dateKey(entry.date): BlockedDate(
             date: DateFormatter.dateOnly(entry.date),
             reason: entry.reason,
           ),
       },
       _settings = initialSettings ?? const StudioSettings();

  final List<StudioSpecial> _specials;
  final Map<String, BlockedDate> _blockedDates;
  StudioSettings _settings;
  final List<void Function()> _listeners = [];

  void addListener(void Function() listener) => _listeners.add(listener);

  void removeListener(void Function() listener) => _listeners.remove(listener);

  void _notify() {
    for (final listener in List<void Function()>.of(_listeners)) {
      listener();
    }
  }

  @override
  List<StudioSpecial> getSpecials() => List<StudioSpecial>.unmodifiable(_specials);

  @override
  StudioSpecial addSpecial(StudioSpecial special) {
    _specials.insert(0, special);
    _notify();
    return special;
  }

  @override
  StudioSpecial toggleSpecial(String specialId) {
    final index = _specials.indexWhere((s) => s.id == specialId);
    if (index == -1) {
      throw ArgumentError.value(specialId, 'specialId', 'Special not found');
    }
    final updated = _specials[index].copyWith(isActive: !_specials[index].isActive);
    _specials[index] = updated;
    _notify();
    return updated;
  }

  @override
  void removeSpecial(String specialId) {
    _specials.removeWhere((s) => s.id == specialId);
    _notify();
  }

  @override
  List<BlockedDate> getBlockedDates() {
    final list = _blockedDates.values.toList()..sort((a, b) => a.date.compareTo(b.date));
    return List<BlockedDate>.unmodifiable(list);
  }

  @override
  BlockedDate? getBlockedDate(DateTime date) => _blockedDates[DateFormatter.dateKey(date)];

  @override
  bool isDateBlocked(DateTime date) => _blockedDates.containsKey(DateFormatter.dateKey(date));

  @override
  void blockDate(DateTime date, {required String reason}) {
    final normalized = DateFormatter.dateOnly(date);
    final trimmed = reason.trim();
    _blockedDates[DateFormatter.dateKey(normalized)] = BlockedDate(
      date: normalized,
      reason: trimmed.isEmpty ? 'Photographer unavailable on this date.' : trimmed,
    );
    _notify();
  }

  @override
  void unblockDate(DateTime date) {
    if (_blockedDates.remove(DateFormatter.dateKey(date)) != null) {
      _notify();
    }
  }

  @override
  StudioSettings getSettings() => _settings;

  @override
  void updateSettings(StudioSettings settings) {
    _settings = settings;
    _notify();
  }
}
