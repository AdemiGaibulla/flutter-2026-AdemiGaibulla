import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'settings_model.dart';

import 'package:users_api2/features/users/users_model.dart';
import 'package:users_api2/features/auth/auth_model.dart';
import 'package:users_api2/features/about/about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();
    final users = context.watch<UsersModel>().items;
    final cities = users.map((u) => u.address.city).toSet().toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Dark mode'),
              value: settings.darkMode,
              onChanged: settings.setDark,
            ),

            DropdownButtonFormField<String>(
              initialValue: settings.city,
              decoration: const InputDecoration(labelText: 'Filter by city'),
              items: [
                const DropdownMenuItem(value: null, child: Text('All cities')),
                ...cities.map(
                  (city) => DropdownMenuItem(value: city, child: Text(city)),
                ),
              ],
              onChanged: settings.setCity,
            ),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
              child: const Text('About'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await context.read<AuthModel>().logout();

                if (!context.mounted) return;

                Navigator.pop(context);
              },
              child: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
