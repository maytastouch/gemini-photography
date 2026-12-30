import '../../core/utils/date_formatter.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/usecases/update_booking_status.dart';
import 'listenable_state.dart';

/// Top-level sections available inside the photographer CMS dashboard.
enum CmsTab {
  bookings('Bookings'),
  calendar('Schedule Calendar'),
  clients('Client Directory');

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
  });

  final int totalBookings;
  final int pendingCount;
  final int confirmedCount;
  final int confirmedRevenueCents;
  final int uniqueClientCount;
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
    DateTime Function()? clock,
  }) : _bookingRepository = bookingRepository,
       _updateBookingStatus = updateBookingStatus {
    final today = DateFormatter.dateOnly((clock ?? DateTime.now)());
    _focusedMonth = DateTime(today.year, today.month, 1);
    _selectedCalendarDate = today;
  }

  final BookingRepository _bookingRepository;
  final UpdateBookingStatus _updateBookingStatus;

  CmsTab _activeTab = CmsTab.bookings;
  BookingStatus? _statusFilter;
  String _searchQuery = '';
  String? _selectedBookingId;
  late DateTime _focusedMonth;
  late DateTime _selectedCalendarDate;

  CmsTab get activeTab => _activeTab;
  BookingStatus? get statusFilter => _statusFilter;
  String get searchQuery => _searchQuery;
  DateTime get focusedMonth => _focusedMonth;
  DateTime get selectedCalendarDate => _selectedCalendarDate;

  List<Booking> get allBookings => _bookingRepository.getAllBookings();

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

  void refreshExternalChanges() {
    notifyListeners();
  }
}
