import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:note_app/core/database/note_app_database.dart';
import 'package:note_app/features/notes/data/dao/note_dao.dart';
import 'package:note_app/features/notes/data/datasource/note_local_ds.dart';
import 'package:note_app/features/notes/data/repository/note_repository.dart';

final noteAppdatabaseProvider = Provider((ref) {
  return NoteAppDatabase();
});

final noteDaoProvider = Provider((ref) {
  return NoteDao(ref.read(noteAppdatabaseProvider));
});

final noteLocalDsProvider = Provider((ref) {
  return NoteLocalDs(ref.read(noteDaoProvider));
});

final noteRepositoryProvider = Provider((ref) {
  return NoteRepository(ref.read(noteLocalDsProvider));
});
