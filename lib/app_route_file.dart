import 'package:blog_drift_app/screens/create_screens/create_blog_page.dart';
import 'package:blog_drift_app/screens/home_screens/home_page.dart';
import 'package:blog_drift_app/screens/post_screens/post_page.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppRoutes {
  AppRoutes._();
  static const homePage = '/homePage';
  static const postPage = '/postPage';
  static const createBlogPage = '/createBlogPage';
}

List<GetPage> appRouteFile = <GetPage>[
  GetPage(name: AppRoutes.homePage, page: () => HomePage()),
  GetPage(name: AppRoutes.postPage, page: () => PostPage()),
  GetPage(name: AppRoutes.createBlogPage, page: () => CreateBlogPage()),
];
