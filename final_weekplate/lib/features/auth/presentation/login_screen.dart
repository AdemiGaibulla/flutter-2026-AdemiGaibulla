import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../state/auth_notifier.dart';

class LoginScreen extends StatefulWidget {
  final AuthNotifier notifier;

  const LoginScreen({super.key, required this.notifier});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final form = _formKey.currentState;

    if (form == null) {
      return;
    }

    if (form.validate()) {
      widget.notifier.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  texts.get('welcome'),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),

                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: texts.get('email'),
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return texts.get('enterEmail');
                    }

                    if (!value.contains('@')) {
                      return texts.get('validEmail');
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: texts.get('password'),
                    border: const OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return texts.get('enterPassword');
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                AnimatedBuilder(
                  animation: widget.notifier,
                  builder: (context, child) {
                    final errorMessage = widget.notifier.errorMessage;

                    return Column(
                      children: [
                        if (errorMessage != null)
                          Text(
                            errorMessage,
                            style: const TextStyle(color: Colors.red),
                          ),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: widget.notifier.isLoading
                                ? null
                                : _login,
                            child: widget.notifier.isLoading
                                ? const CircularProgressIndicator()
                                : Text(texts.get('login')),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
