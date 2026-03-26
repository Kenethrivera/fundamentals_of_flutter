import 'package:flutter/material.dart';
import 'routes/app_routes.dart';

void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext contest) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Church Ministry App',
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }


}