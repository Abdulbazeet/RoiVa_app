import 'package:drift/drift.dart';

class DailyLogDatabase extends Table {
  TextColumn get userId => text()();
  TextColumn get dateKey => text()();
  IntColumn get waterGlass => integer().nullable()();
  IntColumn get sleepTime => integer().nullable()();
  RealColumn get weight => real().nullable()();
  TextColumn get symptoms => text().nullable()();
  IntColumn get menstralUpdate => integer().nullable()();
  TextColumn get exerciseInfo => text().nullable()();
  TextColumn get emojiInfo => text().nullable()();
  DateTimeColumn get today => dateTime().nullable()();
  TextColumn get mealModel => text().nullable()();
  // DateTimeColumn get lastPeriod => dateTime().nullable()();

  // offline stuffs

  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {userId, dateKey};
}
