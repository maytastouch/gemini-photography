import '../../core/utils/date_formatter.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/photography_package.dart';
import '../../domain/entities/studio_settings.dart';
import '../../domain/entities/studio_special.dart';
import '../../domain/entities/time_slot.dart';
import '../../domain/repositories/package_repository.dart';
import '../../domain/repositories/studio_settings_repository.dart';
import '../../domain/usecases/create_booking.dart';
import '../../domain/usecases/get_available_slots.dart';
import 'listenable_state.dart';

/// Presentation state controller managing the interactive customer booking flow.
class BookingController extends ListenableState {
  BookingController({
    required PackageRepository packageRepository,
    required GetAvailableSlots getAvailableSlots,
    required CreateBooking createBooking,
    StudioSettingsRepository? studioSettingsRepository,
    DateTime Function()? clock,
  }) : _getAvailableSlots = getAvailableSlots,
       _createBooking = createBooking,
       _studioSettingsRepository = studioSettingsRepository,
       _clock = clock ?? DateTime.now,
       packages = packageRepository.getPackages() {
    _selectedPackage = packages.firstWhere(
      (pkg) => pkg.isPopular,
      orElse: () => packages.first,
    );
    _selectedDate = _findInitialOpenDate(_clock());
    _focusedMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    _refreshAvailability();
  }

  final GetAvailableSlots _getAvailableSlots;
  final CreateBooking _createBooking;
  final StudioSettingsRepository? _studioSettingsRepository;
  final DateTime Function() _clock;
  final List<PhotographyPackage> packages;

  late PhotographyPackage _selectedPackage;
  final Set<String> _selectedAddOnIds = {};
  late DateTime _focusedMonth;
  late DateTime _selectedDate;
  late DayAvailability _dayAvailability;
  String? _selectedTimeSlot;

  String _clientName = '';
  String _clientEmail = '';
  String _clientPhone = '';
  String _locationNotes = '';
  Map<String, String> _fieldErrors = const {};
  Booking? _confirmedBooking;

  StudioSettings get studioSettings =>
      _studioSettingsRepository?.getSettings() ?? const StudioSettings();

  List<PhotographyPackage> get visiblePackages {
    final hidden = studioSettings.hiddenPackageIds;
    final list = packages.where((p) => !hidden.contains(p.id)).toList();
    return list.isEmpty ? packages : list;
  }

  List<StudioSpecial> get activeSpecials {
    final all = _studioSettingsRepository?.getSpecials() ?? const <StudioSpecial>[];
    return all.where((s) => s.isActive).toList();
  }

  /// Returns the highest-percentage active special applicable to [package], if any.
  StudioSpecial? activeSpecialForPackage(PhotographyPackage package) {
    StudioSpecial? best;
    for (final special in activeSpecials) {
      if (special.appliesToPackage(package.id)) {
        if (best == null || special.discountPercent > best.discountPercent) {
          best = special;
        }
      }
    }
    return best;
  }

  int effectivePackagePriceCents(PhotographyPackage package) {
    final special = activeSpecialForPackage(package);
    if (special == null) return package.priceCents;
    return special.applyDiscountCents(package.priceCents);
  }

  PhotographyPackage get selectedPackage => _selectedPackage;
  Set<String> get selectedAddOnIds => Set<String>.unmodifiable(_selectedAddOnIds);
  DateTime get focusedMonth => _focusedMonth;
  DateTime get selectedDate => _selectedDate;
  DayAvailability get dayAvailability => _dayAvailability;
  String? get selectedTimeSlot => _selectedTimeSlot;
  DateTime get today => DateFormatter.dateOnly(_clock());

  String get clientName => _clientName;
  String get clientEmail => _clientEmail;
  String get clientPhone => _clientPhone;
  String get locationNotes => _locationNotes;
  Map<String, String> get fieldErrors => _fieldErrors;
  Booking? get confirmedBooking => _confirmedBooking;

  int get selectedPackageEffectivePriceCents => effectivePackagePriceCents(_selectedPackage);

  int get selectedAddOnsTotalCents =>
      selectedAddOns.fold<int>(0, (sum, addOn) => sum + addOn.priceCents);

  int get totalPriceCents => selectedPackageEffectivePriceCents + selectedAddOnsTotalCents;

  int get depositCents => (totalPriceCents * studioSettings.depositPercentage / 100).round();

  List<PackageAddOn> get selectedAddOns =>
      _selectedPackage.addOns.where((a) => _selectedAddOnIds.contains(a.id)).toList();

  DayAvailability availabilityForDate(DateTime date) {
    return _getAvailableSlots(
      date: date,
      requestedDurationMinutes: _selectedPackage.durationMinutes,
    );
  }

  void selectPackage(PhotographyPackage package) {
    if (_selectedPackage.id == package.id && _confirmedBooking == null) return;
    _selectedPackage = package;
    _selectedAddOnIds.clear();
    _confirmedBooking = null;
    _fieldErrors = const {};
    _refreshAvailability();
    notifyListeners();
  }

  void toggleAddOn(String addOnId) {
    if (_selectedAddOnIds.contains(addOnId)) {
      _selectedAddOnIds.remove(addOnId);
    } else {
      _selectedAddOnIds.add(addOnId);
    }
    notifyListeners();
  }

  void previousMonth() {
    _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    notifyListeners();
  }

  void nextMonth() {
    _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    notifyListeners();
  }

  void selectDate(DateTime date) {
    final normalized = DateFormatter.dateOnly(date);
    final check = availabilityForDate(normalized);
    if (!check.isStudioOpen) return;

    _selectedDate = normalized;
    _focusedMonth = DateTime(normalized.year, normalized.month, 1);
    _fieldErrors = Map<String, String>.from(_fieldErrors)
      ..remove('date')
      ..remove('timeSlot');
    _refreshAvailability();
    notifyListeners();
  }

  void selectTimeSlot(String slotLabel) {
    final matching = _dayAvailability.slots.where((s) => s.label == slotLabel).firstOrNull;
    if (matching == null || !matching.isAvailable) return;
    _selectedTimeSlot = slotLabel;
    _fieldErrors = Map<String, String>.from(_fieldErrors)..remove('timeSlot');
    notifyListeners();
  }

  void setClientName(String value) {
    _clientName = value;
    if (_fieldErrors.containsKey('clientName')) {
      _fieldErrors = Map<String, String>.from(_fieldErrors)..remove('clientName');
      notifyListeners();
    }
  }

  void setClientEmail(String value) {
    _clientEmail = value;
    if (_fieldErrors.containsKey('clientEmail')) {
      _fieldErrors = Map<String, String>.from(_fieldErrors)..remove('clientEmail');
      notifyListeners();
    }
  }

  void setClientPhone(String value) {
    _clientPhone = value;
    if (_fieldErrors.containsKey('clientPhone')) {
      _fieldErrors = Map<String, String>.from(_fieldErrors)..remove('clientPhone');
      notifyListeners();
    }
  }

  void setLocationNotes(String value) {
    _locationNotes = value;
  }

  void refreshExternalChanges() {
    if (!visiblePackages.any((p) => p.id == _selectedPackage.id)) {
      _selectedPackage = visiblePackages.first;
      _selectedAddOnIds.clear();
    }
    if (!availabilityForDate(_selectedDate).isStudioOpen) {
      _selectedDate = _findInitialOpenDate(_clock());
      _focusedMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    }
    _refreshAvailability();
    notifyListeners();
  }

  bool submitBooking() {
    try {
      final effectivePkg = PhotographyPackage(
        id: _selectedPackage.id,
        title: _selectedPackage.title,
        subtitle: _selectedPackage.subtitle,
        category: _selectedPackage.category,
        priceCents: selectedPackageEffectivePriceCents,
        durationMinutes: _selectedPackage.durationMinutes,
        deliverableCount: _selectedPackage.deliverableCount,
        turnaroundDays: _selectedPackage.turnaroundDays,
        features: _selectedPackage.features,
        imageAssetKey: _selectedPackage.imageAssetKey,
        isPopular: _selectedPackage.isPopular,
        addOns: _selectedPackage.addOns,
      );

      final created = _createBooking(
        CreateBookingRequest(
          package: effectivePkg,
          date: _selectedDate,
          timeSlotLabel: _selectedTimeSlot ?? '',
          selectedAddOnIds: _selectedAddOnIds.toList(),
          clientName: _clientName,
          clientEmail: _clientEmail,
          clientPhone: _clientPhone,
          locationNotes: _locationNotes,
        ),
      );
      _confirmedBooking = created;
      _fieldErrors = const {};
      _refreshAvailability();
      notifyListeners();
      return true;
    } on BookingValidationException catch (e) {
      _fieldErrors = Map<String, String>.unmodifiable(e.fieldErrors);
      notifyListeners();
      return false;
    }
  }

  void startNewBooking() {
    _confirmedBooking = null;
    _selectedAddOnIds.clear();
    _clientName = '';
    _clientEmail = '';
    _clientPhone = '';
    _locationNotes = '';
    _fieldErrors = const {};
    _refreshAvailability();
    notifyListeners();
  }

  DateTime _findInitialOpenDate(DateTime reference) {
    var candidate = DateFormatter.dateOnly(reference);
    for (var i = 0; i < 30; i++) {
      final availability = _getAvailableSlots(
        date: candidate,
        requestedDurationMinutes: _selectedPackage.durationMinutes,
      );
      if (availability.isStudioOpen && availability.availableCount > 0) {
        return candidate;
      }
      candidate = candidate.add(const Duration(days: 1));
    }
    return DateFormatter.dateOnly(reference).add(const Duration(days: 1));
  }

  void _refreshAvailability() {
    _dayAvailability = availabilityForDate(_selectedDate);
    final stillAvailable = _dayAvailability.slots.any(
      (s) => s.label == _selectedTimeSlot && s.isAvailable,
    );
    if (!stillAvailable) {
      final firstOpen = _dayAvailability.slots.where((s) => s.isAvailable).firstOrNull;
      _selectedTimeSlot = firstOpen?.label;
    }
  }
}
