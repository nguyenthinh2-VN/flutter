import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../domain/models/movie.dart';
import 'seat_selection_screen.dart';

class ShowtimeSelectionScreen extends StatefulWidget {
  final Movie movie;

  const ShowtimeSelectionScreen({
    super.key,
    required this.movie,
  });

  @override
  State<ShowtimeSelectionScreen> createState() => _ShowtimeSelectionScreenState();
}

class _ShowtimeSelectionScreenState extends State<ShowtimeSelectionScreen> {
  int _selectedDateIndex = 0;

  final List<Map<String, String>> _dates = [
    {'day': 'Hôm nay', 'date': '01/08'},
    {'day': 'Thứ 7', 'date': '02/08'},
    {'day': 'Chủ Nhật', 'date': '03/08'},
    {'day': 'Thứ 2', 'date': '04/08'},
    {'day': 'Thứ 3', 'date': '05/08'},
    {'day': 'Thứ 4', 'date': '06/08'},
    {'day': 'Thứ 5', 'date': '07/08'},
  ];

  final List<Map<String, dynamic>> _cinemas = [
    {
      'name': 'CineTicket Landmark 81',
      'address': '720A Điện Biên Phủ, P. 22, Bình Thạnh, TP.HCM',
      'formats': [
        {
          'type': '2D Phụ Đề',
          'times': ['10:15', '13:30', '16:45', '19:20', '21:50'],
        },
        {
          'type': 'IMAX 3D Phụ Đề',
          'times': ['14:00', '20:10'],
        },
      ],
    },
    {
      'name': 'CineTicket Vincom Đồng Khởi',
      'address': '72 Lê Thánh Tôn, Bến Nghé, Quận 1, TP.HCM',
      'formats': [
        {
          'type': '2D Phụ Đề',
          'times': ['11:00', '14:15', '17:30', '20:45'],
        },
        {
          'type': '3D Lồng Tiếng',
          'times': ['15:10', '18:30'],
        },
      ],
    },
    {
      'name': 'CineTicket Bitexco Financial',
      'address': '2 Hải Triều, Bến Nghé, Quận 1, TP.HCM',
      'formats': [
        {
          'type': '2D Phụ Đề',
          'times': ['12:30', '15:45', '19:00', '22:15'],
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final selectedDateObj = _dates[_selectedDateIndex];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Chọn Suất Chiếu',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Movie Overview Header Banner Card
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.surface,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                  child: Image.network(
                    movie.posterUrl,
                    width: 60,
                    height: 85,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(color: AppTheme.surfaceCard, width: 60, height: 85),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppTheme.primary, width: 0.8),
                            ),
                            child: Text(
                              movie.ageRating,
                              style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 10),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            movie.genre,
                            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '•  ${movie.durationFormatted}',
                            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Date Selector Strip
          Container(
            height: 75,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.surfaceCard,
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
              ),
            ),
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _dates.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final dateObj = _dates[index];
                final isSelected = index == _selectedDateIndex;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDateIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 70,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppTheme.primaryGradient : null,
                      color: isSelected ? null : AppTheme.surface,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : Colors.white.withValues(alpha: 0.08),
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppTheme.primary.withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          dateObj['day']!,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppTheme.textMuted,
                            fontSize: 11,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dateObj['date']!,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppTheme.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Cinema Locations & Showtime Slots List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              physics: const BouncingScrollPhysics(),
              itemCount: _cinemas.length,
              itemBuilder: (context, index) {
                final cinema = _cinemas[index];
                final formats = cinema['formats'] as List<Map<String, dynamic>>;

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cinema Header Info
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              cinema['name'],
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 28, top: 2),
                        child: Text(
                          cinema['address'],
                          style: const TextStyle(color: AppTheme.textMuted, fontSize: 11),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Format Groups (e.g. 2D Phụ Đề, IMAX)
                      ...formats.map((formatObj) {
                        final formatType = formatObj['type'] as String;
                        final times = formatObj['times'] as List<String>;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                formatType,
                                style: const TextStyle(
                                  color: AppTheme.accent,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: times.map((time) {
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SeatSelectionScreen(
                                          movie: movie,
                                          date: '${selectedDateObj['day']} (${selectedDateObj['date']})',
                                          cinemaName: cinema['name'],
                                          showtime: time,
                                          formatType: formatType,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: AppTheme.surface,
                                      borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                                      border: Border.all(
                                        color: AppTheme.primary.withValues(alpha: 0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      time,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
