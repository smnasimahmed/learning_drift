// User / Creator
class User {
  final int? id;
  final String? name;

  User({this.id, this.name});

  factory User.fromJson(Map<String, dynamic>? json) {
    if (json == null) return User();
    return User(id: json['id'] as int?, name: json['name'] as String?);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

// Category
class Category {
  final int? id;
  final String? name;

  Category({this.id, this.name});

  factory Category.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Category();
    return Category(id: json['id'] as int?, name: json['name'] as String?);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

// Reply
class Reply {
  final int? id;
  final String? content;

  Reply({this.id, this.content});

  factory Reply.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Reply();
    return Reply(id: json['id'] as int?, content: json['content'] as String?);
  }

  Map<String, dynamic> toJson() => {'id': id, 'content': content};
}

// Comment
class Comment {
  final int? id;
  final String? content;
  final List<Reply>? replies;

  Comment({this.id, this.content, this.replies});

  factory Comment.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Comment();
    final repliesJson = json['replies'] as List<dynamic>?;
    final repliesList = repliesJson?.map((r) => Reply.fromJson(r as Map<String, dynamic>?)).toList();

    return Comment(id: json['id'] as int?, content: json['content'] as String?, replies: repliesList);
  }

  Map<String, dynamic> toJson() => {'id': id, 'content': content, 'replies': replies?.map((r) => r.toJson()).toList()};
}

// Post
class Post {
  final int? id;
  final String? title;
  final String? content;
  final int? createdAt;
  final User? creator;
  final Category? category;
  final List<Comment>? comments;

  Post({this.id, this.title, this.content, this.createdAt, this.creator, this.category, this.comments});

  factory Post.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Post();

    final commentsJson = json['comments'] as List<dynamic>?;
    final commentsList = commentsJson?.map((c) => Comment.fromJson(c as Map<String, dynamic>?)).toList();

    return Post(
      id: json['id'] as int?,
      title: json['title'] as String?,
      content: json['content'] as String?,
      createdAt: json['createdAt'] as int?,
      creator: User.fromJson(json['creator'] as Map<String, dynamic>?),
      category: Category.fromJson(json['category'] as Map<String, dynamic>?),
      comments: commentsList,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'createdAt': createdAt,
    'creator': creator?.toJson(),
    'category': category?.toJson(),
    'comments': comments?.map((c) => c.toJson()).toList(),
  };
}
