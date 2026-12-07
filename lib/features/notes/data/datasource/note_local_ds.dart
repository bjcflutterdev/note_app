import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/dao/note_dao.dart';
import 'package:note_app/features/notes/models/note_model.dart';

class NoteLocalDs {
  final NoteDao notedao;

  NoteLocalDs(this.notedao);

  Future<List<NoteData>> fetchNote({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return notedao.fetchNote(limit: limit, offset: offset, query: query);
  }

  Future<NoteData?> getIdBy(int id) {
    return notedao.getidBy(id);
  }

  Stream<List<NoteData>> watchNote(Notefilter filter) {
    return notedao.watchNote(filter: filter);
  }

  Future<int> createNote(NoteCompanion entry) {
    return notedao.createNote(entry);
  }

  Future<bool> updateNote(NoteData data) {
    return notedao.updateNote(data);
  }

  Future<int> deleteNote(int id) {
    return notedao.deleteNote(id);
  }
}
