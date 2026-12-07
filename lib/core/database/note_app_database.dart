import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:note_app/features/notes/data/tables/note_table.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'note_app_database.g.dart';

@DriftDatabase(tables: [Note])
class NoteAppDatabase extends _$NoteAppDatabase {
  NoteAppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {},
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();

    final file = File(p.join(dir.path, 'noteapp.sqflite'));

    return NativeDatabase(file);
  });
}
