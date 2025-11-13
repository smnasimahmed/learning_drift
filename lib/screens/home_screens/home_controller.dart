import 'package:get/get.dart';
import '../../data/database_helper/database_service.dart';
import '../../data/repository/blog_repository.dart';
import '../../data/database_helper/insert_data.dart';
import '../../data/model/data_mode.dart';

class HomeController extends GetxController {
  List<Post>? posts; // All posts
  List<Post>? filteredPosts; // Posts after filtering
  bool isLoading = false;

  Categories? selectedOption;
  final List<Categories> options = [Categories.sport, Categories.politics];

  @override
  void onInit() {
    super.onInit();
    fetchAllBlog();
  }

  // Fetch all posts from database
  Future<void> fetchAllBlog() async {
    isLoading = true;
    update();

    final db = await DatabaseService.instance;
    final repo = BlogRepository(db);
    final result = await repo.getAllPostsNested();

    posts = result.map((e) => Post.fromJson(e)).toList();
    filteredPosts = posts; // Initially, show all
    isLoading = false;
    update();
  }

  // Dropdown change
  void setNewValue(Categories? newValue) {
    selectedOption = newValue;
    categorySort(newValue);
    update();
  }

  // Filter posts by category
  void categorySort(Categories? newValue) {
    if (newValue == null) {
      filteredPosts = posts; // reset filter
    } else {
      filteredPosts = posts?.where((post) => post.category?.name == newValue.value).toList();
    }
  }

  // Validator for dropdown
  String? validateDropdown() {
    if (selectedOption == null) return 'Please select an option';
    return null;
  }
}

// // import 'package:blog_drift_app/data/local/drift_database.dart';
// import 'package:blog_drift_app/data/database_helper/insert_data.dart';
// import 'package:blog_drift_app/data/repository/blog_repository.dart';
// import 'package:blog_drift_app/data/database_helper/database_service.dart';
// import 'package:get/get.dart';

// import '../../data/model/data_mode.dart';

// class HomeController extends GetxController {
//   List<Post>? posts;
//   bool isLoading = false;

//   void fetchAllBlog() async {
//     isLoading = true;
//     update();
//     final db = await DatabaseService.instance;
//     final repo = await BlogRepository(db);
//     final result = await repo.getAllPostsNested();
//     print(result);
//     posts = result.map((e) => Post.fromJson(e)).toList();
//     isLoading = false;
//     update();
//   }

//   Categories? selectedOption;
//   final List<Categories> options = [Categories.sport, Categories.politics];

//   String? validateDropdown() {
//     if (selectedOption == null) return 'Please select an option';
//     return null;
//   }

//   void setNewValue(Categories? newValue) {
//     selectedOption = newValue;
//     categorySort(newValue);
//     update();
//   }

//   void categorySort(Categories? newValue) {
//     if (newValue != null && posts != null && posts != []) {
//       var temp = posts!.where((post) => post.category?.name == newValue.value).toList();
//       posts = temp;
//     }
//   }

//   @override
//   void onInit() {
//     fetchAllBlog();
//     super.onInit();
//   }
// }
