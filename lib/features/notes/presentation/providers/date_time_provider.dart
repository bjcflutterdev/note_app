import 'package:flutter_riverpod/flutter_riverpod.dart';

class DateTimeNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    return DateTime.now();
  }

  void updateDate(DateTime time) {
    state = time;
  }
}

final datetimeProvider = NotifierProvider<DateTimeNotifier, DateTime>(
  DateTimeNotifier.new,
);
