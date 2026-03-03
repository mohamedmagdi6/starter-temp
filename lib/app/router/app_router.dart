import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starter_temp/app/config/env.dart';
import '../../features/sample/presentation/screens/sample_screen.dart';
import 'routes.dart';

/// Application router configuration using go_router
class AppRouter {
  AppRouter() {
    _router = GoRouter(
      initialLocation: Routes.sample,
      debugLogDiagnostics: Env.instance.enableLogs == true,
      routes: [
        GoRoute(
          path: Routes.sample,
          name: 'sample',
          pageBuilder: (context, state) =>
              MaterialPage(key: state.pageKey, child: const SampleScreen()),
        ),
        // Add more routes here
      ],
      errorBuilder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text('Page not found: ${state.uri}')),
      ),
    );
  }
  late final GoRouter _router;

  GoRouter get config => _router;
}
