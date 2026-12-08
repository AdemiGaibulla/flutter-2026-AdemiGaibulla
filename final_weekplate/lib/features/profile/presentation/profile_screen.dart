import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onOpenSettings;

  const ProfileScreen({super.key, required this.onOpenSettings});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(texts.get('profile'))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 55),
              ),
              const SizedBox(height: 20),
              Text(
                'WeekPlate User',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(texts.get('welcome')),
              const SizedBox(height: 16),
              SizedBox(
                width: 200,
                child: OutlinedButton.icon(
                  onPressed: onOpenSettings,
                  icon: const Icon(Icons.settings),
                  label: Text(texts.get('settings')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
