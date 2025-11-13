import 'package:drift/drift.dart';

import '../local/drift_database.dart';

class BlogDetailRepository {
  final AppDatabase db;

  BlogDetailRepository(this.db);

  /// Fetch a single blog with its creator, category, comments, and replies
  Future<Map<String, dynamic>?> getPostById(int blogId) async {
    final query = await db
        .customSelect(
          '''
      SELECT 
        posts.id AS postId, posts.title, posts.content AS postContent, posts.created_at AS createdAt,
        users.id AS userId, users.name AS userName,
        categories.id AS categoryId, categories.name AS categoryName,
        comments.id AS commentId, comments.content AS commentContent,
        replies.id AS replyId, replies.content AS replyContent
      FROM posts
      LEFT JOIN users ON users.id = posts.user_id
      LEFT JOIN categories ON categories.id = posts.category_id
      LEFT JOIN comments ON comments.post_id = posts.id
      LEFT JOIN replies ON replies.comment_id = comments.id
      WHERE posts.id = ?
      ORDER BY comments.id ASC, replies.id ASC
    ''',
          variables: [Variable(blogId)],
        )
        .get();

    if (query.isEmpty) return null;

    // 🧩 Nested map construction
    Map<String, dynamic>? post;
    final commentsMap = <int, Map<String, dynamic>>{};

    for (final row in query) {
      post ??= {
        'id': row.data['postId'],
        'title': row.data['title'],
        'content': row.data['postContent'],
        'createdAt': row.data['createdAt'],
        'creator': {'id': row.data['userId'], 'name': row.data['userName']},
        'category': {'id': row.data['categoryId'], 'name': row.data['categoryName']},
        'comments': <Map<String, dynamic>>[],
      };

      final commentId = row.data['commentId'] as int?;
      final replyId = row.data['replyId'] as int?;

      if (commentId != null) {
        final comment = commentsMap.putIfAbsent(commentId, () {
          final newComment = {
            'id': commentId,
            'content': row.data['commentContent'],
            'replies': <Map<String, dynamic>>[],
          };
          (post!['comments'] as List).add(newComment);
          return newComment;
        });

        if (replyId != null) {
          (comment['replies'] as List).add({'id': replyId, 'content': row.data['replyContent']});
        }
      }
    }

    return post;
  }
}
