import 'package:drift/drift.dart';
import 'issues_table.dart';

enum MediaType { image, video }

class MediaItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get issueId =>
      integer().references(Issues, #id, onDelete: KeyAction.cascade)();

  // MediaStore content URI (or file path) of the saved file
  TextColumn get uri => text()();
  TextColumn get displayName => text()();
  TextColumn get mediaType => textEnum<MediaType>()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}