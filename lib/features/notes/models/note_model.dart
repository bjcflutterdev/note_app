import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_model.freezed.dart';

enum NoteSortType { newest, oldest, title, priority }

@freezed
abstract class Notefilter with _$Notefilter {
  const factory Notefilter({
    @Default('') String search,
    @Default(NoteSortType.newest) NoteSortType sort,
    bool? completed,
    int? priority,
    String? category,
  }) = _Notefilter;
}
