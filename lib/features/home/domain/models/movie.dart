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
  final String director;
  final List<CastMember> cast;
  final String? trailerUrl;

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
    this.director = 'Đang cập nhật',
    this.cast = const [],
    this.trailerUrl,
  });

  String get durationFormatted {
    final hours = durationMinutes ~/ 60;
    final mins = durationMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${mins}m';
    }
    return '${mins}m';
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      genre: json['genre'] ?? 'Hành Động',
      durationMinutes: json['durationMinutes'] is int
          ? json['durationMinutes']
          : int.parse(json['durationMinutes']?.toString() ?? '120'),
      rating: json['rating'] is num
          ? (json['rating'] as num).toDouble()
          : double.parse(json['rating']?.toString() ?? '8.0'),
      posterUrl: json['posterUrl'] ?? '',
      bannerUrl: json['bannerUrl'] ?? '',
      synopsis: json['synopsis'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
      isNowShowing: json['isNowShowing'] ?? true,
      isTopFeatured: json['isTopFeatured'] ?? false,
      topRank: json['topRank'] != null ? int.tryParse(json['topRank'].toString()) : null,
      ageRating: json['ageRating'] ?? 'P',
      director: json['director'] ?? 'Đang cập nhật',
      cast: json['cast'] != null
          ? (json['cast'] as List)
              .map((c) => CastMember.fromJson(c as Map<String, dynamic>))
              .toList()
          : const [],
      trailerUrl: json['trailerUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'genre': genre,
      'durationMinutes': durationMinutes,
      'rating': rating,
      'posterUrl': posterUrl,
      'bannerUrl': bannerUrl,
      'synopsis': synopsis,
      'releaseDate': releaseDate,
      'isNowShowing': isNowShowing,
      'isTopFeatured': isTopFeatured,
      'topRank': topRank,
      'ageRating': ageRating,
      'director': director,
      'cast': cast.map((c) => c.toJson()).toList(),
      'trailerUrl': trailerUrl,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'genre': genre,
      'durationMinutes': durationMinutes,
      'rating': rating,
      'posterUrl': posterUrl,
      'bannerUrl': bannerUrl,
      'synopsis': synopsis,
      'releaseDate': releaseDate,
      'isNowShowing': isNowShowing ? 1 : 0,
      'isTopFeatured': isTopFeatured ? 1 : 0,
      'topRank': topRank,
      'ageRating': ageRating,
      'director': director,
      'trailerUrl': trailerUrl,
    };
  }

  factory Movie.fromMap(Map<String, dynamic> map, {List<CastMember> cast = const []}) {
    return Movie(
      id: map['id'],
      title: map['title'],
      genre: map['genre'],
      durationMinutes: map['durationMinutes'],
      rating: (map['rating'] as num).toDouble(),
      posterUrl: map['posterUrl'],
      bannerUrl: map['bannerUrl'],
      synopsis: map['synopsis'],
      releaseDate: map['releaseDate'],
      isNowShowing: map['isNowShowing'] == 1,
      isTopFeatured: map['isTopFeatured'] == 1,
      topRank: map['topRank'],
      ageRating: map['ageRating'] ?? 'P',
      director: map['director'] ?? 'Đang cập nhật',
      cast: cast,
      trailerUrl: map['trailerUrl'],
    );
  }
}

class CastMember {
  final String name;
  final String role;
  final String avatarUrl;

  const CastMember({
    required this.name,
    required this.role,
    required this.avatarUrl,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'role': role,
      'avatarUrl': avatarUrl,
    };
  }
}
