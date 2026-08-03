import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';

class BookingState {
  final List<SeatData> selectedSeats;
  final double discountAmount;
  final String? voucherCode;

  BookingState({
    required this.selectedSeats,
    this.discountAmount = 0,
    this.voucherCode,
  });

  int get seatTotalPrice => selectedSeats.fold(0, (sum, seat) => sum + seat.price);
  int get finalPrice => (seatTotalPrice - discountAmount).toInt();

  BookingState copyWith({
    List<SeatData>? selectedSeats,
    double? discountAmount,
    String? voucherCode,
  }) {
    return BookingState(
      selectedSeats: selectedSeats ?? this.selectedSeats,
      discountAmount: discountAmount ?? this.discountAmount,
      voucherCode: voucherCode ?? this.voucherCode,
    );
  }
}

class BookingNotifier extends Notifier<BookingState> {
  final List<SeatData> _initialSeats;
  
  BookingNotifier(this._initialSeats);

  @override
  BookingState build() {
    return BookingState(selectedSeats: _initialSeats);
  }

  void applyVoucher(String code) {
    if (code.toUpperCase() == 'CINETICKET50') {
      state = state.copyWith(discountAmount: 50000, voucherCode: code);
    }
  }
}

final bookingProvider = NotifierProvider.family<BookingNotifier, BookingState, List<SeatData>>(
  BookingNotifier.new,
);
