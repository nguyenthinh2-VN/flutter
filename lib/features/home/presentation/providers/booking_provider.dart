import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';

enum ComboType { popcorn, drink, snack }

class ComboData {
  final String id;
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  final ComboType type;

  ComboData({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.type,
  });
}

class VoucherData {
  final String code;
  final String title;
  final double discountAmount;

  VoucherData({
    required this.code,
    required this.title,
    required this.discountAmount,
  });
}

class BookingState {
  final List<SeatData> selectedSeats;
  final Map<String, int> selectedCombos; // ComboID -> Quantity
  final List<ComboData> availableCombos;
  final double discountAmount;
  final String? voucherCode;
  final String? voucherError;
  final int secondsLeft;
  final bool isExpired;

  BookingState({
    required this.selectedSeats,
    this.selectedCombos = const {},
    this.availableCombos = const [],
    this.discountAmount = 0,
    this.voucherCode,
    this.voucherError,
    this.secondsLeft = 300,
    this.isExpired = false,
  });

  int get seatTotalPrice => selectedSeats.fold(0, (sum, seat) => sum + seat.price);
  
  int get comboTotalPrice {
    int total = 0;
    selectedCombos.forEach((id, qty) {
      final combo = availableCombos.firstWhere((c) => c.id == id);
      total += combo.price * qty;
    });
    return total;
  }

  int get finalPrice => (seatTotalPrice + comboTotalPrice - discountAmount).toInt().clamp(0, 9999999);

  String get timerText {
    final minutes = (secondsLeft / 60).floor().toString().padLeft(2, '0');
    final seconds = (secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  BookingState copyWith({
    List<SeatData>? selectedSeats,
    Map<String, int>? selectedCombos,
    List<ComboData>? availableCombos,
    double? discountAmount,
    String? voucherCode,
    String? voucherError,
    int? secondsLeft,
    bool? isExpired,
  }) {
    return BookingState(
      selectedSeats: selectedSeats ?? this.selectedSeats,
      selectedCombos: selectedCombos ?? this.selectedCombos,
      availableCombos: availableCombos ?? this.availableCombos,
      discountAmount: discountAmount ?? this.discountAmount,
      voucherCode: voucherCode ?? this.voucherCode,
      voucherError: voucherError, // Luôn cập nhật hoặc null nếu không truyền
      secondsLeft: secondsLeft ?? this.secondsLeft,
      isExpired: isExpired ?? this.isExpired,
    );
  }
}

class BookingNotifier extends Notifier<BookingState> {
  final List<SeatData> _initialSeats;
  Timer? _timer;

  final List<VoucherData> _validVouchers = [
    VoucherData(code: 'WELCOME50', title: 'Giảm 50.000đ cho bạn mới', discountAmount: 50000),
    VoucherData(code: 'MOVIE20', title: 'Ưu đãi phim hè giảm 20.000đ', discountAmount: 20000),
    VoucherData(code: 'FREEPOP', title: 'Tặng 1 Combo Solo (85.000đ)', discountAmount: 85000),
  ];

  BookingNotifier(this._initialSeats);

  @override
  BookingState build() {
    _startTimer();
    ref.onDispose(() => _timer?.cancel());
    
    final mockCombos = [
      ComboData(
        id: 'c1',
        name: 'Combo Solo',
        description: '1 Bắp lớn + 1 Nước ngọt lớn',
        price: 85000,
        imageUrl: 'https://cdn.galaxycine.vn/media/2023/10/12/combo-1_1697103239615.jpg',
        type: ComboType.popcorn,
      ),
      ComboData(
        id: 'c2',
        name: 'Combo Couple',
        description: '1 Bắp lớn + 2 Nước ngọt lớn',
        price: 115000,
        imageUrl: 'https://cdn.galaxycine.vn/media/2023/10/12/combo-2_1697103240835.jpg',
        type: ComboType.popcorn,
      ),
      ComboData(
        id: 'c3',
        name: 'Nước ngọt',
        description: 'Pepsi / 7Up / Mirinda',
        price: 35000,
        imageUrl: 'https://cdn.galaxycine.vn/media/2023/10/12/pepsi_1697103242045.jpg',
        type: ComboType.drink,
      ),
    ];

    return BookingState(
      selectedSeats: _initialSeats,
      availableCombos: mockCombos,
    );
  }

  void updateComboQuantity(String comboId, int delta) {
    final currentQty = state.selectedCombos[comboId] ?? 0;
    final newQty = (currentQty + delta).clamp(0, 99);
    
    final newSelectedCombos = Map<String, int>.from(state.selectedCombos);
    if (newQty == 0) {
      newSelectedCombos.remove(comboId);
    } else {
      newSelectedCombos[comboId] = newQty;
    }
    
    state = state.copyWith(selectedCombos: newSelectedCombos);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsLeft > 0) {
        state = state.copyWith(secondsLeft: state.secondsLeft - 1);
      } else {
        timer.cancel();
        state = state.copyWith(isExpired: true);
      }
    });
  }

  void applyVoucher(String code) {
    final cleanCode = code.trim().toUpperCase();
    if (cleanCode.isEmpty) {
      state = state.copyWith(voucherError: 'Vui lòng nhập mã');
      return;
    }

    try {
      final voucher = _validVouchers.firstWhere((v) => v.code == cleanCode);
      state = state.copyWith(
        discountAmount: voucher.discountAmount,
        voucherCode: cleanCode,
        voucherError: null,
      );
    } catch (e) {
      state = state.copyWith(voucherError: 'Mã giảm giá không hợp lệ');
    }
  }
}

final bookingProvider = NotifierProvider.family<BookingNotifier, BookingState, List<SeatData>>(
  BookingNotifier.new,
);
