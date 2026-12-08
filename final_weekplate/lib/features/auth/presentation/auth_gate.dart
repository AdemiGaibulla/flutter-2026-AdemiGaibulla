import 'package:flutter/material.dart';

import '../state/auth_notifier.dart';
import 'login_screen.dart';

class AuthGate extends StatefulWidget {
  final AuthNotifier notifier;
  final Widget homeScreen;

  const AuthGate({
    super.key,
    required this.notifier,
    required this.homeScreen,
  });

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  void initState() {
    super.initState();
    widget.notifier.checkAuth();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.notifier,
      builder: (context, child) {
        if (widget.notifier.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (widget.notifier.isAuthenticated) {
          return widget.homeScreen;
        }

        return LoginScreen(notifier: widget.notifier);
      },
    );
  }
}