import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/mock_movies.dart';
import '../../domain/models/movie.dart';

// Selected genre filter state
class SelectedGenreNotifier extends Notifier<String> {
  @override
  String build() => 'Tất cả';

  @override
  set state(String value) => super.state = value;
}

final selectedGenreProvider =
    NotifierProvider<SelectedGenreNotifier, String>(SelectedGenreNotifier.new);

// Bottom Navigation active tab index
class CurrentNavIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  @override
  set state(int value) => super.state = value;
}

final currentNavIndexProvider =
    NotifierProvider<CurrentNavIndexNotifier, int>(CurrentNavIndexNotifier.new);

// Top featured movies provider (sorted by rank)
final topMoviesProvider = Provider<List<Movie>>((ref) {
  return MockMovies.movies
      .where((m) => m.isTopFeatured && m.topRank != null)
      .toList()
    ..sort((a, b) => (a.topRank ?? 0).compareTo(b.topRank ?? 0));
});

// Now showing movies filtered by genre
final nowShowingMoviesProvider = Provider<List<Movie>>((ref) {
  final selectedGenre = ref.watch(selectedGenreProvider);
  final movies = MockMovies.movies.where((m) => m.isNowShowing).toList();

  if (selectedGenre == 'Tất cả') {
    return movies;
  }
  return movies.where((m) => m.genre == selectedGenre).toList();
});

// Coming soon movies filtered by genre
final comingSoonMoviesProvider = Provider<List<Movie>>((ref) {
  final selectedGenre = ref.watch(selectedGenreProvider);
  final movies = MockMovies.movies.where((m) => !m.isNowShowing).toList();

  if (selectedGenre == 'Tất cả') {
    return movies;
  }
  return movies.where((m) => m.genre == selectedGenre).toList();
});
