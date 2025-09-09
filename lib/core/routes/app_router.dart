import 'package:flutter/material.dart';
import '../../views/home_view.dart';
import '../../views/repo_details_view.dart';

class AppRoutes {
  static const String home = '/';
  static const String repoDetails = '/repo-details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case repoDetails:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => RepoDetailsView(arg: args ?? {}),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404 - Page Not Found')),
          ),
        );
    }
  }
}
