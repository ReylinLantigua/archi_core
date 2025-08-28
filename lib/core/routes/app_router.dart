import 'package:flutter/material.dart';

import '../../features/login/view/pages/login_page.dart';
import '../../features/home/view/home_page.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> generateRouter(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Ruta no encontrada"))),
        );
    }
  }
}
