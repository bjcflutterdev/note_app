import 'package:flutter_riverpod/flutter_riverpod.dart';

class PasswordNotifier extends Notifier<bool> {
  @override
  bool build() {
    return false;
  }

  void vissiblePassword() {
    state = !state;
  }
}

final passwordProvider = NotifierProvider<PasswordNotifier, bool>(
  PasswordNotifier.new,
);
