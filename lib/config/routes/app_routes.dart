import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app_riverpod/config/routes/router_location.dart';
import 'package:todo_app_riverpod/views/screens/todo_app.dart';
final navigationKey=GlobalKey<NavigatorState>();
final appRoutes=[
  GoRoute(path: RouterLocation.home,

  parentNavigatorKey:navigationKey,
    builder:TodoHomePage.builder
  ),

];