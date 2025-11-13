import 'package:blog_drift_app/data/database_helper/database_service.dart';
import 'package:blog_drift_app/data/database_helper/insert_data.dart';
import 'package:blog_drift_app/data/model/data_mode.dart';
import 'package:blog_drift_app/data/repository/blog_detail_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
  Post? post;
  late int id;
  TextEditingController commentController = TextEditingController();
  // TextEditingController replyController = TextEditingController();

  bool isLoading = false;
  bool enableReply = false;

  void fetchAllBlog(int id) async {
    isLoading = true;
    update();
    final db = DatabaseService.instance;
    final repo = BlogDetailRepository(db);
    final result = await repo.getPostById(id);
    print(result);
    post = Post.fromJson(result);
    isLoading = false;
    update();
  }

  void writeComment(int postId) {
    insertCommnet(postId: postId, content: commentController.text);
    fetchAllBlog(id);
    commentController.clear();
    update();
  }

  void writeReply({required int commentId, required String content}) {
    insertReply(commentId: commentId, content: content);
    fetchAllBlog(id);
    update();
  }

  @override
  void dispose() {
    commentController.dispose();
    // replyController.dispose();
    super.dispose();
  }

  @override
  void onInit() {
    isLoading = true;
    id = Get.arguments as int;
    fetchAllBlog(id);
    super.onInit();
  }
}
