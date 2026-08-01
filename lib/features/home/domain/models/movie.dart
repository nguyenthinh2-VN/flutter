class Movie {
  final int id;
  final String title;
  final String genre;
  final int durationMinutes;
  final double rating;
  final String posterUrl;
  final String bannerUrl;
  final String synopsis;
  final String releaseDate;
  final bool isNowShowing;
  final bool isTopFeatured;
  final int? topRank;
  final String ageRating; // e.g. 'P', 'C13', 'C16', 'C18'

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.durationMinutes,
    required this.rating,
    required this.posterUrl,
    required this.bannerUrl,
    required this.synopsis,
    required this.releaseDate,
    this.isNowShowing = true,
    this.isTopFeatured = false,
    this.topRank,
    this.ageRating = 'P',
  });

  String get durationFormatted {
    final hours = durationMinutes ~/ 60;
    final mins = durationMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${mins}m';
    }
    return '${mins}m';
  }
}
