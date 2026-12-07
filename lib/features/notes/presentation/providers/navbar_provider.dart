import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavbarNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void currentIndex(int index) {
    state = index;
  }
}

final navbarProvider = NotifierProvider<NavbarNotifier, int>(
  NavbarNotifier.new,
);
