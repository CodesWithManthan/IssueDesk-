// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_dao.dart';

// ignore_for_file: type=lint
mixin _$IssueDaoMixin on DatabaseAccessor<AppDatabase> {
  $IssuesTable get issues => attachedDatabase.issues;
  $MediaItemsTable get mediaItems => attachedDatabase.mediaItems;
  IssueDaoManager get managers => IssueDaoManager(this);
}

class IssueDaoManager {
  final _$IssueDaoMixin _db;
  IssueDaoManager(this._db);
  $$IssuesTableTableManager get issues =>
      $$IssuesTableTableManager(_db.attachedDatabase, _db.issues);
  $$MediaItemsTableTableManager get mediaItems =>
      $$MediaItemsTableTableManager(_db.attachedDatabase, _db.mediaItems);
}
