import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/datasource/note_local_ds.dart';
import 'package:note_app/features/notes/models/note_model.dart';

class NoteRepository {
  final NoteLocalDs noteLocalDs;

  NoteRepository(this.noteLocalDs);

  Future<List<NoteData>> fetchNote({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return noteLocalDs.fetchNote(limit: limit, offset: offset, query: query);
  }

  Future<NoteData?> getIdBy(int id) {
    return noteLocalDs.getIdBy(id);
  }

  Stream<List<NoteData>> watchNote(Notefilter filter) {
    return noteLocalDs.watchNote(filter);
  }

  Future<int> createNote(NoteCompanion entry) {
    return noteLocalDs.createNote(entry);
  }

  Future<bool> updateNote(NoteData data) {
    return noteLocalDs.updateNote(data);
  }

  Future<int> deleteNote(int id) {
    return noteLocalDs.deleteNote(id);
  }
}
