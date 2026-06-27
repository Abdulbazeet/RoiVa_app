import 'package:drift/drift.dart';

class CycleEvent extends Table {
  //primary key

  TextColumn get eventType => text()();
  TextColumn get date => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get userId => text().nullable()();

  // primary values
  @override
  Set<Column> get primaryKey => {date, userId};
}
