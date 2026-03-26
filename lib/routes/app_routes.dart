import 'package:flutter/material.dart';

import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/ministries_page.dart';
import '../pages/gallery_page.dart';
import '../pages/event_page.dart';

class AppRoutes {

  static const String home = "/home";
  static const String events = "/events";
  static const String gallery = "/gallery";
  static const String ministries = "/ministries";
  static const String profile = "/profile";

  static Map<String, WidgetBuilder> routes = {
    home : (context) => const HomePage(),
    profile : (context) => const ProfilePage(),
    ministries : (context) => const MinistriesPage(),
    gallery : (context) => const GalleryPage(),
    events : (context) => const EventPage()
  };
}