import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/database/tables/cycle_event.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:oviora/database/tables/log_data.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [DailyLogDatabase, CycleEvent])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => await m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        // Drop and recreate the table with new primary key
        await m.deleteTable('cycle_event');
        await m.createTable(cycleEvent);
      }
      if (from < 3) {
        // Add the new mealModel column
        await m.addColumn(dailyLogDatabase, dailyLogDatabase.mealModel);
      }
      if(from <4){
        await m.deleteTable('cycle_event');
        await m.createTable(cycleEvent);      }
      // if (from < 3) {
      //   // Add lastPeriod column to dailyLogDatabase
      //   await m.addColumn(dailyLogDatabase, dailyLogDatabase.lastPeriod);
      // }
    },
  );
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'oviora.db'));
    return NativeDatabase.createInBackground(file);
  });
}
