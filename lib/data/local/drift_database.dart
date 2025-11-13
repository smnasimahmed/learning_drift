import 'dart:io';
import 'package:blog_drift_app/data/local/tables/categories.dart';
import 'package:blog_drift_app/data/local/tables/comments.dart';
import 'package:blog_drift_app/data/local/tables/posts.dart';
import 'package:blog_drift_app/data/local/tables/replies.dart';
import 'package:blog_drift_app/data/local/tables/users.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'drift_database.g.dart';

@DriftDatabase(tables: [Users, Categories, Posts, Comments, Replies])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from == 1) {
        await m.addColumn(posts, posts.createdAt);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'blog.sqlite'));

    // // Force delete old database
    // if (await file.exists()) {
    //   await file.delete();
    //   print('🧹 Deleted old database at: ${file.path}');
    // }

    return NativeDatabase.createInBackground(file);
  });
}
