import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/ticket.dart';

class MyTicketsNotifier extends Notifier<List<Ticket>> {
  @override
  List<Ticket> build() => [];

  void addTicket(Ticket ticket) {
    state = [ticket, ...state];
  }
}

final myTicketsProvider = NotifierProvider<MyTicketsNotifier, List<Ticket>>(MyTicketsNotifier.new);
