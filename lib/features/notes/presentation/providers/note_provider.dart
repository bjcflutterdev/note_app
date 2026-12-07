import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/tables/note_table.dart';
import 'package:note_app/features/notes/presentation/providers/all_provider.dart';
import 'package:note_app/features/notes/presentation/providers/note_filter_provider.dart';

class NoteNotifier extends StreamNotifier<List<NoteData>> {
  @override
  Stream<List<NoteData>> build() {
    final filter = ref.watch(notefilterProvider);

    final repo = ref.watch(noteRepositoryProvider);

    return repo.watchNote(filter);
  }

  Future<void> addNote({
    required String title,
    String? description,
    String? category,
    DateTime? dueDate,
    NotePriority priority = NotePriority.low,
  }) async {
    final repo = ref.watch(noteRepositoryProvider);

    await repo.createNote(
      NoteCompanion.insert(
        title: title.trim(),
        description: Value(description),
        category: Value(category),
        dueDate: Value(dueDate),
        priority: Value(priority),
      ),
    );
  }

  Future<void> updateNote(NoteData data) async {
    final repo = ref.watch(noteRepositoryProvider);

    await repo.updateNote(data);
  }

  Future<void> deleteNote(int id) async {
    final repo = ref.watch(noteRepositoryProvider);

    await repo.deleteNote(id);
  }
}

final noteProvider = StreamNotifierProvider<NoteNotifier, List<NoteData>>(
  NoteNotifier.new,
);
