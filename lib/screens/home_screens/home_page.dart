import 'package:blog_drift_app/app_route_file.dart';
import 'package:blog_drift_app/data/database_helper/insert_data.dart';
import 'package:blog_drift_app/screens/home_screens/home_controller.dart';
import 'package:blog_drift_app/screens/home_screens/home_loading.dart';
import 'package:blog_drift_app/screens/loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('All Blogs'),
            centerTitle: true,
            elevation: 1,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: SizedBox(
                  width: 160,
                  child: DropdownButtonFormField<Categories>(
                    isExpanded: true,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    hint: const Text('Filter by'),
                    value: controller.selectedOption,
                    onChanged: controller.setNewValue,
                    validator: (_) => controller.validateDropdown(),
                    items: controller.options
                        .map<DropdownMenuItem<Categories>>(
                          (Categories value) => DropdownMenuItem<Categories>(value: value, child: Text(value.value)),
                        )
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: Colors.deepPurple,
            icon: const Icon(Icons.add),
            onPressed: () => Get.toNamed(
              AppRoutes.createBlogPage,
            )?.then((_) => Get.snackbar('Success', 'Blog uploaded successfully!')),
            label: const Text('Add Blog'),
          ),
          body: AppLoading(
            loaderChild: const HomeLoading(),
            isLoading: controller.isLoading,
            child: controller.posts == null || controller.posts!.isEmpty
                ? const Center(
                    child: Text('No Blog Available', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  )
                : const BlogList(),
          ),
        );
      },
    );
  }
}

class BlogList extends StatelessWidget {
  const BlogList({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        final posts = controller.filteredPosts ?? [];

        if (posts.isEmpty) {
          return const Center(child: Text('No posts in this category'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16.0),
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            return GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.postPage, arguments: post.id),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
                shadowColor: Colors.black12,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.title ?? 'Untitled', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        post.content ?? '',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[700], fontSize: 14, height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.person, size: 16, color: Colors.deepPurple),
                              const SizedBox(width: 6),
                              Text(post.creator?.name ?? 'Unknown Author', style: TextStyle(color: Colors.grey[600])),
                            ],
                          ),
                          Text(
                            post.createdAt?.toString() ?? '',
                            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// class BlogList extends StatelessWidget {
//   const BlogList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<HomeController>(
//       builder: (controller) {
//         final posts = controller.posts!;
//         return ListView.separated(
//           padding: const EdgeInsets.all(16.0),
//           separatorBuilder: (_, __) => const SizedBox(height: 14),
//           itemCount: posts.length,
//           itemBuilder: (context, index) {
//             final post = posts[index];
//             return GestureDetector(
//               onTap: () => Get.toNamed(AppRoutes.postPage, arguments: post.id),
//               child: Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 elevation: 2,
//                 shadowColor: Colors.black12,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(post.title ?? 'Untitled', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 8),
//                       Text(
//                         post.content ?? '',
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(color: Colors.grey[700], fontSize: 14, height: 1.4),
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               const Icon(Icons.person, size: 16, color: Colors.deepPurple),
//                               const SizedBox(width: 6),
//                               Text(post.creator?.name ?? 'Unknown Author', style: TextStyle(color: Colors.grey[600])),
//                             ],
//                           ),
//                           Text(
//                             post.createdAt?.toString() ?? '',
//                             style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
