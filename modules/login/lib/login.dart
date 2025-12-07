import 'package:flutter/material.dart';
import 'package:core/app_state.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            AppState.userName = "Pankaj Ram";
            context.go('/dashboard');
          },
          child: Text("Login"),
        ),
      ),
    );
  }
}
