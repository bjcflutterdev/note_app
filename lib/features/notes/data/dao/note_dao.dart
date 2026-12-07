import 'package:drift/drift.dart';
import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/tables/note_table.dart';
import 'package:note_app/features/notes/models/note_model.dart';

part 'note_dao.g.dart';

@DriftAccessor(tables: [Note])
class NoteDao extends DatabaseAccessor<NoteAppDatabase> with _$NoteDaoMixin {
  NoteDao(super.db);

  Future<List<NoteData>> fetchNote({
    required int limit,
    required int offset,
    String query = '',
  }) {
    final stml = select(note);

    if (query.isNotEmpty) {
      stml.where((tbl) => tbl.title.like('%$query%'));
    }

    stml
      ..limit(limit, offset: offset)
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);

    return stml.get();
  }

  Future<NoteData?> getidBy(int id) {
    return (select(note)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<NoteData>> watchNote({required Notefilter filter}) {
    final stml = select(note);

    if (filter.search.isNotEmpty) {
      stml.where(
        (t) =>
            t.title.like('%${filter.search}%') |
            t.description.like('%${filter.search}%'),
      );
    }

    if (filter.completed != null) {
      stml.where((t) => t.isDone.equals(filter.completed!));
    }

    if (filter.category != null) {
      stml.where((t) => t.category.equals(filter.category!));
    }

    switch (filter.sort) {
      case NoteSortType.newest:
        stml.orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
        break;

      case NoteSortType.oldest:
        stml.orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
        break;

      case NoteSortType.title:
        stml.orderBy([(t) => OrderingTerm.asc(t.title)]);
        break;

      case NoteSortType.priority:
        stml.orderBy([(t) => OrderingTerm.desc(t.priority)]);
        break;
    }
    return stml.watch();
  }

  Future<int> createNote(NoteCompanion entry) {
    return into(note).insert(entry);
  }

  Future<bool> updateNote(NoteData data) {
    return update(note).replace(data);
  }

  Future<int> deleteNote(int id) {
    return (delete(note)..where((t) => t.id.equals(id))).go();
  }
}
