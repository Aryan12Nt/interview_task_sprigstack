import 'package:flutter/material.dart';
import 'package:interview_task/Pages/auth/Screens/login_page.dart';
import 'package:interview_task/Routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      routes: Routes.routes,
      initialRoute: Routes.login,
    );
  }
}
