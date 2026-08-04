import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import 'providers/home_providers.dart';
import 'widgets/cinema_bottom_nav_bar.dart';
import 'widgets/genre_chip_list.dart';
import 'widgets/home_header.dart';
import 'widgets/movie_horizontal_list.dart';
import 'widgets/top_movie_carousel.dart';
import 'my_tickets_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentNavIndexProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: _buildBody(currentIndex),
      bottomNavigationBar: const CinemaBottomNavBar(),
    );
  }

  Widget _buildBody(int index) {
    switch (index) {
      case 0:
        return const _HomeContent();
      case 1:
        return const MyTicketsScreen();
      default:
        return const _HomeContent();
    }
  }
}

class _HomeContent extends ConsumerWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topMovies = ref.watch(topMoviesProvider);
    final nowShowingMovies = ref.watch(nowShowingMoviesProvider);
    final comingSoonMovies = ref.watch(comingSoonMoviesProvider);

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            // Header App Bar
            const HomeHeader(),

            const SizedBox(height: 12),

            // Carousel Top Phim Nổi Bật (Featured Top Movies)
            TopMovieCarousel(movies: topMovies),

            const SizedBox(height: 24),

            // Row Chip Thể Loại (Genre Selector)
            const GenreChipList(),

            const SizedBox(height: 24),

            // Horizontal List - Đang Chiếu (Now Showing)
            MovieHorizontalList(
              title: '🔥 Đang Chiếu',
              movies: nowShowingMovies,
              isComingSoon: false,
            ),

            const SizedBox(height: 24),

            // Horizontal List - Sắp Chiếu (Coming Soon)
            MovieHorizontalList(
              title: '🍿 Sắp Chiếu',
              movies: comingSoonMovies,
              isComingSoon: true,
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
