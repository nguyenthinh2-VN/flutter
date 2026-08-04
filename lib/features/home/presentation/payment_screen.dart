import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_lt_android/core/theme/app_theme.dart';
import 'package:flutter_lt_android/core/widgets/cinema_button.dart';
import 'package:flutter_lt_android/core/widgets/gradient_background.dart';
import 'package:flutter_lt_android/features/home/presentation/providers/booking_provider.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';
import 'package:flutter_lt_android/features/home/presentation/ticket_success_screen.dart';
import 'package:flutter_lt_android/features/home/domain/models/ticket.dart';
import 'package:flutter_lt_android/features/home/presentation/providers/ticket_provider.dart';
import 'package:flutter_lt_android/features/home/domain/models/movie.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  final List<SeatData> selectedSeats;
  final Movie movie;
  final String date;
  final String showtime;
  final String cinemaName;

  const PaymentScreen({
    super.key,
    required this.selectedSeats,
    required this.movie,
    required this.date,
    required this.showtime,
    required this.cinemaName,
  });

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  bool _isProcessing = false;

  void _handlePayment(int finalPrice) async {
    setState(() => _isProcessing = true);
    
    // Giả lập xử lý thanh toán 2 giây
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;
    setState(() => _isProcessing = false);

    // Lưu vé vào danh sách Vé của tôi
    final newTicket = Ticket(
      id: 'CT-${DateTime.now().millisecondsSinceEpoch}',
      movie: widget.movie,
      date: widget.date,
      showtime: widget.showtime,
      cinemaName: widget.cinemaName,
      selectedSeats: widget.selectedSeats,
      totalPrice: finalPrice,
      purchaseDate: DateTime.now(),
    );
    ref.read(myTicketsProvider.notifier).addTicket(newTicket);

    // Chuyển sang màn hình Phát hành vé + QR
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => TicketSuccessScreen(
          movie: widget.movie,
          date: widget.date,
          showtime: widget.showtime,
          cinemaName: widget.cinemaName,
          selectedSeats: widget.selectedSeats,
          totalPrice: finalPrice,
        ),
      ),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingState = ref.watch(bookingProvider(widget.selectedSeats));

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Thanh toán',
                  style: GoogleFonts.outfit(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                
                // Card số dư ví (Mock)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Số dư Ví CineTicket',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '1.500.000 đ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        '**** **** **** 8888',
                        style: TextStyle(color: Colors.white70, fontSize: 16, letterSpacing: 2),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Thông tin tổng tiền
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Tổng số tiền cần trả',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                      Text(
                        '${bookingState.finalPrice} đ',
                        style: const TextStyle(
                          color: AppTheme.primary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                CinemaButton(
                  text: 'XÁC NHẬN THANH TOÁN',
                  isLoading: _isProcessing,
                  onPressed: () => _handlePayment(bookingState.finalPrice),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
