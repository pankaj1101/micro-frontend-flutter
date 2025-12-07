import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login/login_routes.dart';
import 'package:micro_frontend/core/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: LoginRoutes.path,
      routes: AppRoutes.routes,
    );
    return MaterialApp.router(
      title: 'Flutter',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      routerConfig: router,
    );
  }
}
