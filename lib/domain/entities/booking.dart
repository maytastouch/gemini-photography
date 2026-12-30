/// Lifecycle state of a photography booking managed in the photographer CMS.
enum BookingStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  completed('Completed'),
  cancelled('Cancelled');

  const BookingStatus(this.label);

  final String label;
}

/// A client photography booking record shared between storefront checkout and CMS.
class Booking {
  const Booking({
    required this.id,
    required this.referenceCode,
    required this.packageId,
    required this.packageTitle,
    required this.date,
    required this.startHour,
    required this.startMinute,
    required this.timeSlotLabel,
    required this.durationMinutes,
    required this.totalPriceCents,
    required this.addOnIds,
    required this.clientName,
    required this.clientEmail,
    required this.clientPhone,
    required this.locationNotes,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String referenceCode;
  final String packageId;
  final String packageTitle;
  final DateTime date;
  final int startHour;
  final int startMinute;
  final String timeSlotLabel;
  final int durationMinutes;
  final int totalPriceCents;
  final List<String> addOnIds;
  final String clientName;
  final String clientEmail;
  final String clientPhone;
  final String locationNotes;
  final BookingStatus status;
  final DateTime createdAt;

  int get startMinutesFromMidnight => startHour * 60 + startMinute;
  int get endMinutesFromMidnight => startMinutesFromMidnight + durationMinutes;

  Booking copyWith({
    BookingStatus? status,
    String? locationNotes,
  }) {
    return Booking(
      id: id,
      referenceCode: referenceCode,
      packageId: packageId,
      packageTitle: packageTitle,
      date: date,
      startHour: startHour,
      startMinute: startMinute,
      timeSlotLabel: timeSlotLabel,
      durationMinutes: durationMinutes,
      totalPriceCents: totalPriceCents,
      addOnIds: addOnIds,
      clientName: clientName,
      clientEmail: clientEmail,
      clientPhone: clientPhone,
      locationNotes: locationNotes ?? this.locationNotes,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
