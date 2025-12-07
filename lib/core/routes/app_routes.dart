import 'package:dashboard/dashboard_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:login/login_routes.dart';
import 'package:profile/profile_routes.dart';
import 'package:setting/setting_routes.dart';

class AppRoutes {
  static List<GoRoute> routes = [
    ...LoginRoutes.routes,
    ...DashboardRoutes.routes,
    ...ProfileRoutes.routes,
    ...SettingRoutes.routes,
  ];
}
