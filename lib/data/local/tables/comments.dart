import 'package:blog_drift_app/data/local/tables/posts.dart';
import 'package:drift/drift.dart';

class Comments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get postId => integer().references(Posts, #id)();
  TextColumn get content => text()();
}
