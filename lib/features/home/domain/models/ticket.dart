import 'movie.dart';
import 'package:flutter_lt_android/features/home/presentation/seat_selection_screen.dart';

class Ticket {
  final String id;
  final Movie movie;
  final String date;
  final String showtime;
  final String cinemaName;
  final List<SeatData> selectedSeats;
  final int totalPrice;
  final DateTime purchaseDate;

  Ticket({
    required this.id,
    required this.movie,
    required this.date,
    required this.showtime,
    required this.cinemaName,
    required this.selectedSeats,
    required this.totalPrice,
    required this.purchaseDate,
  });
}
