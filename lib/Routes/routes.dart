import 'package:flutter/cupertino.dart';
import 'package:interview_task/Pages/auth/Screens/login_page.dart';
import 'package:interview_task/Pages/auth/Screens/signup_page.dart';
import 'package:interview_task/Pages/posts/Screens/home_page.dart';
import 'package:interview_task/Pages/posts/Screens/product_detail_page.dart';

class Routes {
  static const login = "/login";
  static const signup = "/signup";
  static const home = "/home";
  static const postDetailPage = "/postDetailPage";


  static Map<String, WidgetBuilder> routes = {
    login: (_) => LoginPage(),
    signup: (_) => SignupPage(),
    home: (_) => HomePage(),
    postDetailPage: (_) => PostDetailPage()
  };
}
