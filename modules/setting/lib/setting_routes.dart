import 'package:go_router/go_router.dart';
import 'package:setting/setting_screen.dart';

class SettingRoutes {
  static const path = '/setting';
  static const name = 'setting';

  static List<GoRoute> routes = [
    GoRoute(
      path: path,
      name: name,
      builder: (context, state) => const SettingScreen(),
    ),
  ];
}
