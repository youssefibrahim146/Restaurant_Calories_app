import 'package:flutter/material.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    // this arguments to be passed in any screen like this ( arguments as ClassName )
    final arguments = settings.arguments;

    switch (settings.name) {
      default:
        return MaterialPageRoute(
          builder: (context) => unknownRoute(settings.name),
        );
    }
  }

  Widget unknownRoute(String? route) {
    return Scaffold(
      body: Center(
        child: Text(
          'No route defined for $route',
          // style: TextStyles.font18DarkBlueSemiBold,
        ),
      ),
    );
  }
}
