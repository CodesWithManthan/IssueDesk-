import 'package:drift/drift.dart';

class Issues extends Table {
  IntColumn get id => integer().autoIncrement()();

  // Who owns the device (signed-in Google account)
  TextColumn get deviceOwner => text()();

  // The submitting user (screen 2)
  TextColumn get userName => text().withLength(min: 1, max: 100)();
  TextColumn get userEmail => text()();
  TextColumn get userContact => text()();

  // Screen 3
  TextColumn get title => text().withLength(min: 1, max: 150)();
  TextColumn get description => text()();
  TextColumn get userDevice => text()(); // e.g. "Google Pixel 7 · Android 14"

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}