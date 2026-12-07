// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_dao.dart';

// ignore_for_file: type=lint
mixin _$NoteDaoMixin on DatabaseAccessor<NoteAppDatabase> {
  $NoteTable get note => attachedDatabase.note;
  NoteDaoManager get managers => NoteDaoManager(this);
}

class NoteDaoManager {
  final _$NoteDaoMixin _db;
  NoteDaoManager(this._db);
  $$NoteTableTableManager get note =>
      $$NoteTableTableManager(_db.attachedDatabase, _db.note);
}
