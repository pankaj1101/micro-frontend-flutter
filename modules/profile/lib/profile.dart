import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  static const route = '/profile';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Text("User Profile Screen"),
      ),
    );
  }
}

// class ProfileModule {
//   static Map<String, WidgetBuilder> routes = {
//     ProfileScreen.route: (context) => ProfileScreen(),
//   };
// }
