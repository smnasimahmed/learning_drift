import 'package:blog_drift_app/screens/loader.dart';
import 'package:blog_drift_app/screens/post_screens/post_controller.dart';
import 'package:blog_drift_app/screens/post_screens/post_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return GetBuilder<PostController>(
      init: PostController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: const EdgeInsets.all(22.0),
            child: AppLoading(
              isLoading: controller.isLoading,
              loaderChild: const PostLoader(),
              child: controller.post == null
                  ? const Center(child: Text('No data'))
                  : SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Post Header
                          Text(
                            controller.post!.creator!.name!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const Text('Author'),
                          const SizedBox(height: 30),

                          // Post Content
                          Text(controller.post!.content ?? '', style: const TextStyle(fontSize: 16)),
                          const Divider(height: 40),

                          // Comment Input
                          SizedBox(
                            height: 35,
                            child: TextFormField(
                              onFieldSubmitted: (value) => controller.writeComment(controller.post!.id!),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                                hintText: 'Write a comment...',
                                border: OutlineInputBorder(),
                              ),
                              controller: controller.commentController,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Comments List
                          ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.post?.comments?.length ?? 0,
                            itemBuilder: (context, index) {
                              final comment = controller.post!.comments![index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Comment Text
                                    Text(comment.content ?? '', style: const TextStyle(fontSize: 15)),
                                    const SizedBox(height: 10),

                                    // Reply Input
                                    controller.enableReply
                                        ? Text('Reply')
                                        : SizedBox(
                                            width: width / 1.3,
                                            height: 30,
                                            child: TextFormField(
                                              onFieldSubmitted: (value) =>
                                                  controller.writeReply(commentId: comment.id!, content: value),
                                              decoration: const InputDecoration(
                                                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                                                hintText: 'Reply to this comment...',
                                                border: OutlineInputBorder(),
                                              ),
                                              controller: TextEditingController(), // controller.replyController,
                                            ),
                                          ),
                                    const SizedBox(height: 10),

                                    // Replies List
                                    ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: comment.replies?.length ?? 0,
                                      itemBuilder: (context, replyIndex) {
                                        final reply = comment.replies![replyIndex].content ?? '';
                                        return Padding(
                                          padding: const EdgeInsets.only(top: 5.0, left: 15),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Container(
                                              width: width / 1.35,
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade100,
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(color: Colors.grey.shade300),
                                              ),
                                              child: Text(reply),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
