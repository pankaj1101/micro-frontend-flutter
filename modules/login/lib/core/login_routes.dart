import 'package:go_router/go_router.dart';
import 'package:login/presentation/screens/login_screen.dart';

class LoginRoutes {
  static const path = '/login';
  static const name = 'login';

  static List<GoRoute> routes = [
    GoRoute(
      path: path,
      name: name,
      builder: (context, state) => const LoginScreen(),
    ),
  ];
}
