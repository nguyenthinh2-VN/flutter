import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserDisplayNameNotifier extends Notifier<String> {
  @override
  String build() => 'Alex';

  void updateName(String newName) {
    state = newName;
  }
}

final userDisplayNameProvider =
    NotifierProvider<UserDisplayNameNotifier, String>(UserDisplayNameNotifier.new);
