import 'package:go_router/go_router.dart';
import 'package:profile/profile.dart';

class ProfileRoutes {
  static const path = '/profile';
  static const name = 'profile';

  static List<GoRoute> routes = [
    GoRoute(
      path: path,
      name: name,
      builder: (context, state) => const ProfileScreen(),
    ),
  ];
}
