import 'package:flutter/material.dart';
import 'package:goldly/core/presentation/home_screen.dart';
import 'package:goldly/core/routing/routes.dart';

class AppRouter {
  MaterialPageRoute<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const HomeScreen();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return const Scaffold(
              body: Center(child: Text('Something went wrong')),
            );
          },
        );
    }
  }
}
