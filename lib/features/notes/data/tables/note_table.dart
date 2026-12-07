import 'package:drift/drift.dart';

enum NotePriority { low, medium, high }

class Note extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get category => text().nullable()();
  BoolColumn get isDone => boolean().withDefault(Constant(false))();

  IntColumn get priority =>
      intEnum<NotePriority>().withDefault(Constant(NotePriority.low.index))();
  DateTimeColumn get dueDate => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
