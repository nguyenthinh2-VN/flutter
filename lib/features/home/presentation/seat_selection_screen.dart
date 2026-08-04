import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/cinema_button.dart';
import '../domain/models/movie.dart';
import 'package:flutter_lt_android/features/home/presentation/combo_selection_screen.dart';

enum SeatType { standard, vip, sweetbox }
enum SeatStatus { available, selected, occupied }

class SeatData {
  final String id; // e.g. "E4"
  final String row;
  final int number;
  final SeatType type;
  SeatStatus status;

  SeatData({
    required this.id,
    required this.row,
    required this.number,
    required this.type,
    this.status = SeatStatus.available,
  });

  int get price {
    switch (type) {
      case SeatType.vip:
        return 120000;
      case SeatType.sweetbox:
        return 240000;
      case SeatType.standard:
        return 90000;
    }
  }
}

class SeatSelectionScreen extends StatefulWidget {
  final Movie movie;
  final String date;
  final String cinemaName;
  final String showtime;
  final String formatType;

  const SeatSelectionScreen({
    super.key,
    required this.movie,
    required this.date,
    required this.cinemaName,
    required this.showtime,
    required this.formatType,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late List<List<SeatData>> _seatGrid;
  final Set<String> _selectedSeatIds = {};

  @override
  void initState() {
    super.initState();
    _initSeatMap();
  }

  void _initSeatMap() {
    final rows = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];
    _seatGrid = [];

    // Occupied seat IDs for realistic demo
    final occupiedIds = {'A3', 'A4', 'C5', 'C6', 'E4', 'E5', 'F2'};

    for (int r = 0; r < rows.length; r++) {
      final rowName = rows[r];
      List<SeatData> rowSeats = [];

      SeatType type = SeatType.standard;
      if (rowName == 'E' || rowName == 'F' || rowName == 'G') {
        type = SeatType.vip;
      } else if (rowName == 'H') {
        type = SeatType.sweetbox;
      }

      int count = rowName == 'H' ? 4 : 8; // 4 double seats for sweetbox, 8 for others

      for (int s = 1; s <= count; s++) {
        final seatId = '$rowName$s';
        final isOccupied = occupiedIds.contains(seatId);

        rowSeats.add(
          SeatData(
            id: seatId,
            row: rowName,
            number: s,
            type: type,
            status: isOccupied ? SeatStatus.occupied : SeatStatus.available,
          ),
        );
      }
      _seatGrid.add(rowSeats);
    }
  }

  int get _totalPrice {
    int total = 0;
    for (final row in _seatGrid) {
      for (final seat in row) {
        if (_selectedSeatIds.contains(seat.id)) {
          total += seat.price;
        }
      }
    }
    return total;
  }

  String get _selectedSeatsFormatted {
    if (_selectedSeatIds.isEmpty) return 'Chưa chọn ghế';
    final list = _selectedSeatIds.toList()..sort();
    return list.join(', ');
  }

  String _formatCurrency(int amount) {
    if (amount == 0) return '0 đ';
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(str[i]);
    }
    return '${buffer.toString()} đ';
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              widget.movie.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 2),
            Text(
              '${widget.cinemaName} • ${widget.showtime}',
              style: const TextStyle(color: AppTheme.textMuted, fontSize: 11),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Curved Screen Graphic ("MÀN HÌNH CHIẾU PHIM")
                Column(
                  children: [
                    CustomPaint(
                      size: const Size(300, 24),
                      painter: _ScreenCurvePainter(),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'MÀN HÌNH CHIẾU PHIM',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textMuted,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),

                const SizedBox(height: 36),

                // Interactive Seat Grid Map
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: _seatGrid.map((rowSeats) {
                      final rowName = rowSeats.first.row;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Row Label (A, B, C...)
                            SizedBox(
                              width: 20,
                              child: Text(
                                rowName,
                                style: const TextStyle(
                                  color: AppTheme.textMuted,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),

                            // Seats Row
                            Wrap(
                              spacing: rowName == 'H' ? 12 : 8,
                              children: rowSeats.map((seat) {
                                final isSelected = _selectedSeatIds.contains(seat.id);
                                return _buildSeatWidget(seat, isSelected);
                              }).toList(),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 32),

                // Legend Bar (Chú thích loại ghế & trạng thái)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildLegendItem('Trống', AppTheme.surface, border: Colors.white.withValues(alpha: 0.3)),
                      _buildLegendItem('Đang chọn', AppTheme.primary, isGradient: true),
                      _buildLegendItem('Đã đặt', Colors.white.withValues(alpha: 0.15), isOccupied: true),
                      _buildLegendItem('VIP (120k)', const Color(0xFFF59E0B)),
                      _buildLegendItem('Đôi (240k)', const Color(0xFFEC4899)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Bar (Total Price & Checkout Button)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: AppTheme.surface.withValues(alpha: 0.95),
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    // Selected Seats Summary & Price
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ghế chọn: $_selectedSeatsFormatted',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppTheme.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatCurrency(_totalPrice),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Action Button
                    SizedBox(
                      width: 160,
                      child: CinemaButton(
                        text: 'TIẾP TỤC',
                        icon: Icons.arrow_forward_rounded,
                        onPressed: _selectedSeatIds.isEmpty
                            ? null
                            : () {
                                // Lấy danh sách SeatData đã chọn
                                List<SeatData> selectedSeats = [];
                                for (var row in _seatGrid) {
                                  for (var seat in row) {
                                    if (_selectedSeatIds.contains(seat.id)) {
                                      selectedSeats.add(seat);
                                    }
                                  }
                                }

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ComboSelectionScreen(
                                      movie: widget.movie,
                                      date: widget.date,
                                      cinemaName: widget.cinemaName,
                                      showtime: widget.showtime,
                                      formatType: widget.formatType,
                                      selectedSeats: selectedSeats,
                                    ),
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatWidget(SeatData seat, bool isSelected) {
    Color seatColor = AppTheme.surface;
    Color borderColor = Colors.white.withValues(alpha: 0.2);

    if (seat.status == SeatStatus.occupied) {
      seatColor = Colors.white.withValues(alpha: 0.1);
      borderColor = Colors.transparent;
    } else if (isSelected) {
      seatColor = AppTheme.primary;
      borderColor = AppTheme.primary;
    } else if (seat.type == SeatType.vip) {
      borderColor = const Color(0xFFF59E0B);
    } else if (seat.type == SeatType.sweetbox) {
      borderColor = const Color(0xFFEC4899);
    }

    final isSweetbox = seat.type == SeatType.sweetbox;
    final width = isSweetbox ? 44.0 : 28.0;

    return GestureDetector(
      onTap: seat.status == SeatStatus.occupied
          ? null
          : () {
              setState(() {
                if (_selectedSeatIds.contains(seat.id)) {
                  _selectedSeatIds.remove(seat.id);
                } else {
                  _selectedSeatIds.add(seat.id);
                }
              });
            },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: width,
        height: 28,
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.primaryGradient : null,
          color: isSelected ? null : seatColor,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? Colors.transparent : borderColor,
            width: isSelected ? 0 : 1.2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.5),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: seat.status == SeatStatus.occupied
            ? Icon(Icons.close_rounded, size: 14, color: Colors.white.withValues(alpha: 0.3))
            : Text(
                '${seat.number}',
                style: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.textSecondary,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, {Color? border, bool isGradient = false, bool isOccupied = false}) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            gradient: isGradient ? AppTheme.primaryGradient : null,
            color: isGradient ? null : color,
            borderRadius: BorderRadius.circular(3),
            border: border != null ? Border.all(color: border) : null,
          ),
          child: isOccupied
              ? Icon(Icons.close_rounded, size: 10, color: Colors.white.withValues(alpha: 0.4))
              : null,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 10),
        ),
      ],
    );
  }
}

class _ScreenCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4);

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
