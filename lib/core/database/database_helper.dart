import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/home/data/mock_movies.dart';
import '../../features/home/domain/models/movie.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cineticket.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE movies (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        genre TEXT NOT NULL,
        durationMinutes INTEGER NOT NULL,
        rating REAL NOT NULL,
        posterUrl TEXT NOT NULL,
        bannerUrl TEXT NOT NULL,
        synopsis TEXT NOT NULL,
        releaseDate TEXT NOT NULL,
        isNowShowing INTEGER NOT NULL,
        isTopFeatured INTEGER NOT NULL,
        topRank INTEGER,
        ageRating TEXT NOT NULL,
        director TEXT NOT NULL,
        trailerUrl TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE cast_members (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        movieId INTEGER NOT NULL,
        name TEXT NOT NULL,
        role TEXT NOT NULL,
        avatarUrl TEXT NOT NULL,
        FOREIGN KEY (movieId) REFERENCES movies (id) ON DELETE CASCADE
      )
    ''');

    // Seed initial 6 movies provided by user
    for (final movie in MockMovies.movies) {
      await db.insert('movies', movie.toMap());
      for (final cast in movie.cast) {
        await db.insert('cast_members', {
          'movieId': movie.id,
          'name': cast.name,
          'role': cast.role,
          'avatarUrl': cast.avatarUrl,
        });
      }
    }
  }

  // Insert a single movie
  Future<void> insertMovie(Movie movie) async {
    final db = await instance.database;
    await db.insert(
      'movies',
      movie.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    // Delete existing cast for this movie and re-insert
    await db.delete('cast_members', where: 'movieId = ?', whereArgs: [movie.id]);
    for (final cast in movie.cast) {
      await db.insert('cast_members', {
        'movieId': movie.id,
        'name': cast.name,
        'role': cast.role,
        'avatarUrl': cast.avatarUrl,
      });
    }
  }

  // Insert a list of movies from JSON maps
  Future<int> insertMoviesFromJsonList(List<dynamic> jsonList) async {
    int count = 0;
    for (final item in jsonList) {
      if (item is Map<String, dynamic>) {
        final movie = Movie.fromJson(item);
        await insertMovie(movie);
        count++;
      }
    }
    return count;
  }

  // Get all movies
  Future<List<Movie>> getAllMovies() async {
    final db = await instance.database;
    final movieMaps = await db.query('movies');

    List<Movie> movies = [];
    for (final map in movieMaps) {
      final movieId = map['id'] as int;
      final castMaps = await db.query('cast_members', where: 'movieId = ?', whereArgs: [movieId]);
      final castList = castMaps.map((c) => CastMember.fromJson(c)).toList();
      movies.add(Movie.fromMap(map, cast: castList));
    }
    return movies;
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
