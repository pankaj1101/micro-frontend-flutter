import 'package:core/app_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton(
            onPressed: () {
              context.push('/setting');
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: .center,
        spacing: 24,
        children: [
          Text('Welcome : ${AppState.userName}'),
          Center(
            child: ElevatedButton(
              onPressed: () {
                context.push('/profile');
              },
              child: Text("Go to Profile"),
            ),
          ),
        ],
      ),
    );
  }
}
