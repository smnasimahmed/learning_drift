import '../local/drift_database.dart';

class BlogRepository {
  final AppDatabase db;

  BlogRepository(this.db);

  Future<List<Map<String, dynamic>>> getAllPostsNested() async {
    // 1️⃣ Perform the join
    final query = await db.customSelect('''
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
  ORDER BY posts.created_at DESC
''').get();

    // 2️⃣ Transform into nested structure
    final posts = <int, Map<String, dynamic>>{};

    for (final row in query) {
      final postId = row.data['postId'] as int;
      final commentId = row.data['commentId'] as int?;
      final replyId = row.data['replyId'] as int?;

      posts.putIfAbsent(postId, () {
        return {
          'id': postId,
          'title': row.data['title'],
          'content': row.data['postContent'],
          'createdAt': row.data['createdAt'],
          'creator': {'id': row.data['userId'], 'name': row.data['userName']},
          'category': {'id': row.data['categoryId'], 'name': row.data['categoryName']},
          'comments': <Map<String, dynamic>>[],
        };
      });

      if (commentId != null) {
        final post = posts[postId]!;
        final comments = post['comments'] as List<Map<String, dynamic>>;
        var comment = comments.firstWhere((c) => c['id'] == commentId, orElse: () => {});

        if (comment.isEmpty) {
          comment = {
            'id': commentId,
            'content': row.data['commentContent'],
            'replies': <Map<String, dynamic>>[],
          };
          comments.add(comment);
        }

        if (replyId != null) {
          final replies = comment['replies'] as List<Map<String, dynamic>>;
          replies.add({'id': replyId, 'content': row.data['replyContent']});
        }
      }
    }

    return posts.values.toList();
  }
}
