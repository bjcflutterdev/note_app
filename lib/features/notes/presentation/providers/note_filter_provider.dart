import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/features/notes/models/note_model.dart';

class NotefilterNotifier extends Notifier<Notefilter> {
  @override
  Notefilter build() => Notefilter();

  void search(String value) {
    state = state.copyWith(search: value);
  }

  void sort(NoteSortType value) {
    state = state.copyWith(sort: value);
  }

  void completed(bool? value) {
    state = state.copyWith(completed: value);
  }

  void category(String? value) {
    state = state.copyWith(category: value);
  }

  void priority(int? value) {
    state = state.copyWith(priority: value);
  }

  void clear() {
    state = Notefilter();
  }
}

final notefilterProvider = NotifierProvider<NotefilterNotifier, Notefilter>(
  NotefilterNotifier.new,
);
