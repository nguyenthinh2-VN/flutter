import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_lt_android/core/theme/app_theme.dart';
import 'package:flutter_lt_android/core/widgets/cinema_button.dart';
import 'package:flutter_lt_android/features/home/domain/models/movie.dart';
import 'package:flutter_lt_android/features/home/presentation/providers/booking_provider.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';
import 'package:flutter_lt_android/features/home/presentation/widgets/voucher_selector.dart';
import 'package:flutter_lt_android/features/home/presentation/payment_screen.dart';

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
    // Lắng nghe trạng thái từ Provider
    final bookingState = ref.watch(bookingProvider(selectedSeats));
    final bookingNotifier = ref.read(bookingProvider(selectedSeats).notifier);

    // Xử lý khi hết thời gian giữ ghế
    if (bookingState.isExpired) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showTimeoutDialog(context);
      });
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Tóm tắt đơn hàng', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          // Hiển thị Timer trên thanh AppBar
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.primary.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.timer_outlined, size: 14, color: AppTheme.primary),
                const SizedBox(width: 4),
                Text(
                  bookingState.timerText,
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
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
              bookingState: bookingState,
              formatCurrency: _formatCurrency,
            ),

            const SizedBox(height: 24),

            // Voucher Selector (Chỉ gửi event, không xử lý logic)
            VoucherSelector(
              isApplied: bookingState.voucherCode != null,
              errorText: bookingState.voucherError,
              onApply: (code) => bookingNotifier.applyVoucher(code),
            ),

            const SizedBox(height: 32),

            CinemaButton(
              text: 'THANH TOÁN NGAY',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentScreen(
                      selectedSeats: selectedSeats,
                      movie: movie,
                      date: date,
                      showtime: showtime,
                      cinemaName: cinemaName,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showTimeoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        title: const Text('Hết thời gian giữ ghế', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Thời gian giữ ghế của bạn đã hết. Vui lòng thực hiện lại việc chọn ghế.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Đóng dialog
              Navigator.of(context).pop(); // Quay lại màn hình chọn ghế
            },
            child: const Text('QUAY LẠI', style: TextStyle(color: AppTheme.primary)),
          ),
        ],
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
            child: Image.network(
              movie.posterUrl,
              width: 80,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 110,
                color: Colors.white10,
                child: const Icon(Icons.broken_image_outlined, color: AppTheme.textMuted),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  '$formatType • $date • $showtime',
                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showTimeoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        title: const Text('Hết thời gian giữ ghế', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Thời gian giữ ghế của bạn đã hết. Vui lòng thực hiện lại việc chọn ghế.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Đóng dialog
              Navigator.of(context).pop(); // Quay lại màn hình chọn ghế
            },
            child: const Text('QUAY LẠI', style: TextStyle(color: AppTheme.primary)),
          ),
        ],
      ),
    );
  }
}

class _PriceDetailsCard extends StatelessWidget {
  final String cinemaName;
  final List<SeatData> selectedSeats;
  final BookingState bookingState;
  final String Function(int) formatCurrency;

  const _PriceDetailsCard({
    required this.cinemaName,
    required this.selectedSeats,
    required this.bookingState,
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
          _buildRow('Tiền vé', formatCurrency(bookingState.seatTotalPrice)),
          
          // Hiển thị danh sách Combo nếu có chọn
          if (bookingState.selectedCombos.isNotEmpty) ...[
            const Divider(color: Colors.white10),
            ...bookingState.selectedCombos.entries.map((entry) {
              final combo = bookingState.availableCombos.firstWhere((c) => c.id == entry.key);
              return _buildRow(
                '${entry.value}x ${combo.name}',
                formatCurrency(combo.price * entry.value),
              );
            }),
          ],

          if (bookingState.discountAmount > 0) ...[
            const Divider(color: Colors.white10),
            _buildRow('Giảm giá', '- ${formatCurrency(bookingState.discountAmount.toInt())}', isDiscount: true),
          ],
          const Divider(color: Colors.white10),
          _buildRow('Thành tiền', formatCurrency(bookingState.finalPrice), isPrice: true),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isPrice = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: isPrice ? AppTheme.primary : (isDiscount ? AppTheme.success : Colors.white),
                fontWeight: FontWeight.bold,
                fontSize: isPrice ? 18 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTimeoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        title: const Text('Hết thời gian giữ ghế', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Thời gian giữ ghế của bạn đã hết. Vui lòng thực hiện lại việc chọn ghế.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Đóng dialog
              Navigator.of(context).pop(); // Quay lại màn hình chọn ghế
            },
            child: const Text('QUAY LẠI', style: TextStyle(color: AppTheme.primary)),
          ),
        ],
      ),
    );
  }
}
