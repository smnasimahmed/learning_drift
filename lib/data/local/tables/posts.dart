import 'package:blog_drift_app/data/local/tables/categories.dart';
import 'package:blog_drift_app/data/local/tables/users.dart';
import 'package:drift/drift.dart';

class Posts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get userId => integer().references(Users, #id)();
  IntColumn get categoryId => integer().references(Categories, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
