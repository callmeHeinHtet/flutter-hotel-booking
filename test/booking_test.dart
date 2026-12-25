import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking/models/booking.dart';

void main() {
  Booking sampleStay() => Booking.fromMap({
        'id': 'demo-204',
        'checkInDate': '2026-01-30T12:00:00Z',
        'checkOutDate': '2026-02-02T12:00:00Z',
        'createdAt': DateTime.utc(2026, 1, 10),
        'status': 'Upcoming',
        'roomPrice': 100,
        'subtotal': 300,
        'tax': 21,
        'serviceCharge': 9,
        'discountAmount': 30,
        'totalAmount': 300,
      });

  test('a Friday to Monday stay spans three nights across months', () {
    final booking = sampleStay();
    expect(booking.numberOfNights, 3);
    expect(booking.checkOutDate, DateTime.utc(2026, 2, 2, 12));
  });

  test('legacy cancellation spellings map to the same status', () {
    for (final label in ['Canceled', 'cancelled']) {
      final data = sampleStay().toMap()..['status'] = label;
      expect(Booking.fromMap(data).status, BookingStatus.cancelled);
    }
  });

  test('check-in preserves charges and writes a readable status', () {
    final original = sampleStay();
    final checkedIn = original.copyWith(status: BookingStatus.checkedIn);
    final record = checkedIn.toFirestore();

    expect(original.status, BookingStatus.upcoming);
    expect(record['status'], 'Checked In');
    expect(record['subtotal'], 300);
    expect(record['tax'], 21);
    expect(record['serviceCharge'], 9);
    expect(record['discountAmount'], 30);
    expect(record['totalAmount'], 300);
    expect(Booking.fromMap(checkedIn.toMap()).status, BookingStatus.checkedIn);
  });
}
