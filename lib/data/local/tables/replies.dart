import 'package:blog_drift_app/data/local/tables/comments.dart';
import 'package:drift/drift.dart';

class Replies extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get commentId => integer().references(Comments, #id)();
  TextColumn get content => text()();
}
