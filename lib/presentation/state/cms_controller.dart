import '../../core/utils/date_formatter.dart';
import '../../data/repositories/in_memory_studio_settings_repository.dart';
import '../../domain/entities/blocked_date.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/photography_package.dart';
import '../../domain/entities/studio_settings.dart';
import '../../domain/entities/studio_special.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/repositories/package_repository.dart';
import '../../domain/repositories/studio_settings_repository.dart';
import '../../domain/usecases/update_booking_status.dart';
import 'listenable_state.dart';

/// Top-level sections available inside the photographer CMS dashboard.
enum CmsTab {
  bookings('Bookings'),
  calendar('Availability'),
  specials('Specials'),
  clients('Clients'),
  studio('Studio');

  const CmsTab(this.label);

  final String label;
}

/// Aggregated studio KPI metrics for the CMS header row.
class CmsStudioStats {
  const CmsStudioStats({
    required this.totalBookings,
    required this.pendingCount,
    required this.confirmedCount,
    required this.confirmedRevenueCents,
    required this.uniqueClientCount,
    required this.activeSpecialsCount,
    required this.blockedDatesCount,
  });

  final int totalBookings;
  final int pendingCount;
  final int confirmedCount;
  final int confirmedRevenueCents;
  final int uniqueClientCount;
  final int activeSpecialsCount;
  final int blockedDatesCount;
}

/// Aggregated client profile derived from studio bookings.
class ClientSummary {
  const ClientSummary({
    required this.clientName,
    required this.clientEmail,
    required this.clientPhone,
    required this.bookingCount,
    required this.totalSpendCents,
    required this.lastSessionDate,
    required this.latestPackageTitle,
  });

  final String clientName;
  final String clientEmail;
  final String clientPhone;
  final int bookingCount;
  final int totalSpendCents;
  final DateTime lastSessionDate;
  final String latestPackageTitle;
}

/// Presentation controller for the photographer's CMS dashboard.
class CmsController extends ListenableState {
  CmsController({
    required BookingRepository bookingRepository,
    required UpdateBookingStatus updateBookingStatus,
    StudioSettingsRepository? studioSettingsRepository,
    PackageRepository? packageRepository,
    DateTime Function()? clock,
  }) : _bookingRepository = bookingRepository,
       _updateBookingStatus = updateBookingStatus,
       _studioSettingsRepository = studioSettingsRepository ?? InMemoryStudioSettingsRepository(),
       packages = packageRepository?.getPackages() ?? const [] {
    final today = DateFormatter.dateOnly((clock ?? DateTime.now)());
    _focusedMonth = DateTime(today.year, today.month, 1);
    _selectedCalendarDate = today;
  }

  final BookingRepository _bookingRepository;
  final UpdateBookingStatus _updateBookingStatus;
  final StudioSettingsRepository _studioSettingsRepository;
  final List<PhotographyPackage> packages;

  CmsTab _activeTab = CmsTab.bookings;
  BookingStatus? _statusFilter;
  String _searchQuery = '';
  String? _selectedBookingId;
  late DateTime _focusedMonth;
  late DateTime _selectedCalendarDate;

  // Draft form fields for creating a new discount/special
  String _newSpecialTitle = '';
  String _newSpecialCode = '';
  int _newSpecialPercent = 15;
  String? _newSpecialTargetPackageId;
  String _newSpecialValidUntil = 'Limited seasonal offer';

  // Draft reason when blocking a date
  String _blockReason = '';

  CmsTab get activeTab => _activeTab;
  BookingStatus? get statusFilter => _statusFilter;
  String get searchQuery => _searchQuery;
  DateTime get focusedMonth => _focusedMonth;
  DateTime get selectedCalendarDate => _selectedCalendarDate;

  String get newSpecialTitle => _newSpecialTitle;
  String get newSpecialCode => _newSpecialCode;
  int get newSpecialPercent => _newSpecialPercent;
  String? get newSpecialTargetPackageId => _newSpecialTargetPackageId;
  String get newSpecialValidUntil => _newSpecialValidUntil;
  String get blockReason => _blockReason;

  List<Booking> get allBookings => _bookingRepository.getAllBookings();
  List<StudioSpecial> get specials => _studioSettingsRepository.getSpecials();
  List<BlockedDate> get blockedDates => _studioSettingsRepository.getBlockedDates();
  StudioSettings get settings => _studioSettingsRepository.getSettings();

  bool get isSelectedDateBlocked => _studioSettingsRepository.isDateBlocked(_selectedCalendarDate);
  BlockedDate? get selectedBlockedDate =>
      _studioSettingsRepository.getBlockedDate(_selectedCalendarDate);

  bool isDateBlocked(DateTime date) => _studioSettingsRepository.isDateBlocked(date);

  List<Booking> get filteredBookings {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = allBookings.where((booking) {
      if (_statusFilter != null && booking.status != _statusFilter) {
        return false;
      }
      if (query.isEmpty) return true;
      return booking.clientName.toLowerCase().contains(query) ||
          booking.clientEmail.toLowerCase().contains(query) ||
          booking.packageTitle.toLowerCase().contains(query) ||
          booking.referenceCode.toLowerCase().contains(query);
    }).toList();

    filtered.sort((a, b) => a.date.compareTo(b.date));
    return List<Booking>.unmodifiable(filtered);
  }

  Booking? get selectedBooking {
    final id = _selectedBookingId;
    if (id == null) return null;
    return allBookings.where((b) => b.id == id).firstOrNull;
  }

  CmsStudioStats get stats {
    final bookings = allBookings;
    var pending = 0;
    var confirmed = 0;
    var revenueCents = 0;
    final uniqueEmails = <String>{};

    for (final b in bookings) {
      uniqueEmails.add(b.clientEmail.toLowerCase());
      if (b.status == BookingStatus.pending) pending++;
      if (b.status == BookingStatus.confirmed) confirmed++;
      if (b.status == BookingStatus.confirmed || b.status == BookingStatus.completed) {
        revenueCents += b.totalPriceCents;
      }
    }

    return CmsStudioStats(
      totalBookings: bookings.length,
      pendingCount: pending,
      confirmedCount: confirmed,
      confirmedRevenueCents: revenueCents,
      uniqueClientCount: uniqueEmails.length,
      activeSpecialsCount: specials.where((s) => s.isActive).length,
      blockedDatesCount: blockedDates.length,
    );
  }

  List<ClientSummary> get clientSummaries {
    final grouped = <String, List<Booking>>{};
    for (final booking in allBookings) {
      final key = booking.clientEmail.toLowerCase();
      grouped.putIfAbsent(key, () => []).add(booking);
    }

    final summaries = <ClientSummary>[];
    for (final entries in grouped.values) {
      entries.sort((a, b) => b.date.compareTo(a.date));
      final latest = entries.first;
      final totalSpend = entries
          .where((b) => b.status != BookingStatus.cancelled)
          .fold<int>(0, (sum, b) => sum + b.totalPriceCents);

      summaries.add(
        ClientSummary(
          clientName: latest.clientName,
          clientEmail: latest.clientEmail,
          clientPhone: latest.clientPhone,
          bookingCount: entries.length,
          totalSpendCents: totalSpend,
          lastSessionDate: latest.date,
          latestPackageTitle: latest.packageTitle,
        ),
      );
    }

    summaries.sort((a, b) => b.totalSpendCents.compareTo(a.totalSpendCents));
    return List<ClientSummary>.unmodifiable(summaries);
  }

  List<Booking> bookingsOnDate(DateTime date) {
    final matches = _bookingRepository.getBookingsForDate(date).toList()
      ..sort((a, b) => a.startMinutesFromMidnight.compareTo(b.startMinutesFromMidnight));
    return List<Booking>.unmodifiable(matches);
  }

  void setActiveTab(CmsTab tab) {
    if (_activeTab == tab) return;
    _activeTab = tab;
    notifyListeners();
  }

  void setStatusFilter(BookingStatus? status) {
    if (_statusFilter == status) return;
    _statusFilter = status;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void selectBooking(String? bookingId) {
    _selectedBookingId = bookingId;
    notifyListeners();
  }

  void selectCalendarDate(DateTime date) {
    final normalized = DateFormatter.dateOnly(date);
    _selectedCalendarDate = normalized;
    _focusedMonth = DateTime(normalized.year, normalized.month, 1);
    _blockReason = _studioSettingsRepository.getBlockedDate(normalized)?.reason ?? '';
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

  void updateStatus(String bookingId, BookingStatus newStatus) {
    _updateBookingStatus(bookingId: bookingId, newStatus: newStatus);
    notifyListeners();
  }

  // --- Specials & Discounts Management ---
  void setNewSpecialTitle(String value) {
    _newSpecialTitle = value;
  }

  void setNewSpecialCode(String value) {
    _newSpecialCode = value.toUpperCase();
  }

  void setNewSpecialPercent(int percent) {
    _newSpecialPercent = percent.clamp(5, 60);
    notifyListeners();
  }

  void setNewSpecialTargetPackageId(String? packageId) {
    _newSpecialTargetPackageId = packageId;
    notifyListeners();
  }

  void setNewSpecialValidUntil(String value) {
    _newSpecialValidUntil = value;
  }

  void addSpecial() {
    final title = _newSpecialTitle.trim().isEmpty
        ? 'Seasonal $_newSpecialPercent% Off Special'
        : _newSpecialTitle.trim();
    final code = _newSpecialCode.trim().isEmpty
        ? 'GEMINI$_newSpecialPercent'
        : _newSpecialCode.trim().toUpperCase();
    final validLabel = _newSpecialValidUntil.trim().isEmpty
        ? 'Limited time offer'
        : _newSpecialValidUntil.trim();

    final id = 'sp-${DateTime.now().microsecondsSinceEpoch}';
    _studioSettingsRepository.addSpecial(
      StudioSpecial(
        id: id,
        title: title,
        code: code,
        discountPercent: _newSpecialPercent,
        targetPackageId: _newSpecialTargetPackageId,
        validUntilLabel: validLabel,
        isActive: true,
      ),
    );
    _newSpecialTitle = '';
    _newSpecialCode = '';
    notifyListeners();
  }

  void toggleSpecial(String specialId) {
    _studioSettingsRepository.toggleSpecial(specialId);
    notifyListeners();
  }

  void removeSpecial(String specialId) {
    _studioSettingsRepository.removeSpecial(specialId);
    notifyListeners();
  }

  // --- Blackout / Unavailable Dates ---
  void setBlockReason(String reason) {
    _blockReason = reason;
  }

  void toggleBlockSelectedDate() {
    if (isSelectedDateBlocked) {
      _studioSettingsRepository.unblockDate(_selectedCalendarDate);
      _blockReason = '';
    } else {
      _studioSettingsRepository.blockDate(
        _selectedCalendarDate,
        reason: _blockReason.trim().isEmpty
            ? 'Photographer unavailable on this date'
            : _blockReason.trim(),
      );
    }
    notifyListeners();
  }

  void unblockDate(DateTime date) {
    _studioSettingsRepository.unblockDate(date);
    notifyListeners();
  }

  void toggleClosedWeekday(int weekday) {
    final updated = Set<int>.from(settings.closedWeekdays);
    if (updated.contains(weekday)) {
      updated.remove(weekday);
    } else {
      updated.add(weekday);
    }
    _studioSettingsRepository.updateSettings(settings.copyWith(closedWeekdays: updated));
    notifyListeners();
  }

  // --- Studio Controls & Policies ---
  void toggleAcceptingBookings() {
    _studioSettingsRepository.updateSettings(
      settings.copyWith(acceptingBookings: !settings.acceptingBookings),
    );
    notifyListeners();
  }

  void setDepositPercentage(int percent) {
    _studioSettingsRepository.updateSettings(
      settings.copyWith(depositPercentage: percent),
    );
    notifyListeners();
  }

  void togglePackageVisibility(String packageId) {
    final hidden = Set<String>.from(settings.hiddenPackageIds);
    if (hidden.contains(packageId)) {
      hidden.remove(packageId);
    } else if (packages.length - hidden.length > 1) {
      // Keep at least one package visible on storefront
      hidden.add(packageId);
    }
    _studioSettingsRepository.updateSettings(settings.copyWith(hiddenPackageIds: hidden));
    notifyListeners();
  }

  void refreshExternalChanges() {
    notifyListeners();
  }
}
