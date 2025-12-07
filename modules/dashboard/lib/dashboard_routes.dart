import 'package:dashboard/dashboard.dart';
import 'package:go_router/go_router.dart';

class DashboardRoutes {
  static const path = '/dashboard';
  static const name = 'dashboard';

  static List<GoRoute> routes = [
    GoRoute(
      path: path,
      name: name,
      builder: (context, state) => const DashboardScreen(),
    ),
  ];
}
