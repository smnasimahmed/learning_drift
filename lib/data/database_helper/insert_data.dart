// import 'package:blog_drift_app/data/local/drift_database.dart';

import 'package:blog_drift_app/data/local/drift_database.dart';
import 'package:blog_drift_app/data/database_helper/database_service.dart';

Future<void> insertPostData({
  required String creatorName,
  required Categories category,
  required String blogTitle,
  required String blogContent,
}) async {
  final db = DatabaseService.instance;
  // final repo = BlogRepository(db);

  // Check user exists
  final existingUser = await (db.select(db.users)..where((u) => u.name.equals(creatorName))).getSingleOrNull();
  final userId = existingUser?.id ?? await db.into(db.users).insert(UsersCompanion.insert(name: creatorName));

  // Check category exists
  final existingCat = await (db.select(db.categories)..where((c) => c.name.equals(category.value))).getSingleOrNull();
  final catId =
      existingCat?.id ?? await db.into(db.categories).insert(CategoriesCompanion.insert(name: category.value));

  // final userId = await db.into(db.users).insert(UsersCompanion.insert(name: creatorName));
  // final catId = await db
  //     .into(db.categories)
  //     .insert(CategoriesCompanion.insert(name: category.value));

  // final postId =

  await db
      .into(db.posts)
      .insert(PostsCompanion.insert(title: blogTitle, content: blogContent, userId: userId, categoryId: catId));

  // final result = await repo.getAllPostsNested();
  // print(result);
}

Future<void> insertCommnet({required int postId, required String content}) async {
  final db = AppDatabase();

  // final commentId =

  await db.into(db.comments).insert(CommentsCompanion.insert(postId: postId, content: content));
}

Future<void> insertReply({required int commentId, required String content}) async {
  final db = AppDatabase();

  await db.into(db.replies).insert(RepliesCompanion.insert(commentId: commentId, content: content));
}

enum Categories {
  sport('Sport'),
  politics('Politics');

  final String value;

  const Categories(this.value);
}
