import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_lt_android/core/theme/app_theme.dart';
import 'package:flutter_lt_android/core/widgets/cinema_button.dart';
import 'package:flutter_lt_android/features/home/domain/models/movie.dart';
import 'package:flutter_lt_android/features/home/presentation/providers/booking_provider.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';
import 'package:flutter_lt_android/features/home/presentation/widgets/voucher_selector.dart';

class BookingSummaryScreen extends ConsumerWidget {
  final Movie movie;
  final String date;
  final String cinemaName;
  final String showtime;
  final String formatType;
  final List<SeatData> selectedSeats;

  const BookingSummaryScreen({
    super.key,
    required this.movie,
    required this.date,
    required this.cinemaName,
    required this.showtime,
    required this.formatType,
    required this.selectedSeats,
  });

  String _formatCurrency(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return '${buffer.toString()} đ';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lắng nghe trạng thái từ Provider thay vì tự quản lý
    final bookingState = ref.watch(bookingProvider(selectedSeats));
    final bookingNotifier = ref.read(bookingProvider(selectedSeats).notifier);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Tóm tắt đơn hàng', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Thông tin phim (UI Component)
            _MovieSummaryCard(movie: movie, formatType: formatType, date: date, showtime: showtime),
            
            const SizedBox(height: 24),

            // Chi tiết giá (UI Component)
            _PriceDetailsCard(
              cinemaName: cinemaName,
              selectedSeats: selectedSeats,
              seatTotalPrice: bookingState.seatTotalPrice,
              discountAmount: bookingState.discountAmount,
              finalPrice: bookingState.finalPrice,
              formatCurrency: _formatCurrency,
            ),

            const SizedBox(height: 24),

            // Voucher Selector (Chỉ gửi event, không xử lý logic)
            VoucherSelector(
              isApplied: bookingState.voucherCode != null,
              onApply: (code) => bookingNotifier.applyVoucher(code),
            ),

            const SizedBox(height: 32),

            CinemaButton(
              text: 'TIẾP TỤC CHỌN COMBO',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _MovieSummaryCard extends StatelessWidget {
  final Movie movie;
  final String formatType;
  final String date;
  final String showtime;

  const _MovieSummaryCard({required this.movie, required this.formatType, required this.date, required this.showtime});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            child: Image.network(movie.posterUrl, width: 80, height: 110, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movie.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 8),
                Text('$formatType • $date • $showtime', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceDetailsCard extends StatelessWidget {
  final String cinemaName;
  final List<SeatData> selectedSeats;
  final int seatTotalPrice;
  final double discountAmount;
  final int finalPrice;
  final String Function(int) formatCurrency;

  const _PriceDetailsCard({
    required this.cinemaName,
    required this.selectedSeats,
    required this.seatTotalPrice,
    required this.discountAmount,
    required this.finalPrice,
    required this.formatCurrency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        children: [
          _buildRow('Rạp', cinemaName),
          _buildRow('Ghế', selectedSeats.map((s) => s.id).join(', ')),
          const Divider(color: Colors.white10),
          _buildRow('Tiền vé', formatCurrency(seatTotalPrice)),
          if (discountAmount > 0) _buildRow('Giảm giá', '- ${formatCurrency(discountAmount.toInt())}', isDiscount: true),
          const Divider(color: Colors.white10),
          _buildRow('Thành tiền', formatCurrency(finalPrice), isPrice: true),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isPrice = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
          Text(value, style: TextStyle(
            color: isPrice ? AppTheme.primary : (isDiscount ? AppTheme.success : Colors.white),
            fontWeight: FontWeight.bold,
            fontSize: isPrice ? 18 : 14,
          )),
        ],
      ),
    );
  }
}
