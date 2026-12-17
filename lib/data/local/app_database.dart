import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/issue_dao.dart';
import 'tables/issues_table.dart';
import 'tables/media_items_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Issues, MediaItems], daos: [IssueDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'issue_desk'));

  /// For unit tests (pass an in-memory executor).
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      // SQLite ignores FKs by default; needed for ON DELETE CASCADE.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}