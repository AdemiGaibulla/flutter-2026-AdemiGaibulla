import 'package:flutter/material.dart';

import '../../../app/app_localizations.dart';
import '../../auth/state/auth_notifier.dart';

class SettingsScreen extends StatelessWidget {
  final AuthNotifier authNotifier;
  final Locale locale;
  final ThemeMode themeMode;
  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<ThemeMode> onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.authNotifier,
    required this.locale,
    required this.themeMode,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  void _confirmLogout(BuildContext context) {
    final texts = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(texts.get('confirmLogout')),
          content: Text(texts.get('logoutMessage')),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(texts.get('cancel')),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await authNotifier.logout();
              },
              child: Text(texts.get('logout')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(texts.get('settings'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            texts.get('language'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButton<String>(
            value: locale.languageCode,
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'ru', child: Text('Русский')),
              DropdownMenuItem(value: 'kk', child: Text('Қазақша')),
            ],
            onChanged: (value) {
              if (value != null) {
                onLanguageChanged(value);
              }
            },
          ),
          const Divider(height: 32),
          Text(
            texts.get('theme'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          DropdownButton<ThemeMode>(
            value: themeMode,
            isExpanded: true,
            items: [
              DropdownMenuItem(
                value: ThemeMode.light,
                child: Text(texts.get('light')),
              ),
              DropdownMenuItem(
                value: ThemeMode.dark,
                child: Text(texts.get('dark')),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                onThemeChanged(value);
              }
            },
          ),
          const Divider(height: 32),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.info_outline),
            title: Text(texts.get('about')),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'WeekPlate',
                applicationVersion: '1.0.0',
                children: [Text(texts.get('aboutDescription'))],
              );
            },
          ),
          const Divider(height: 32),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.logout),
            title: Text(texts.get('logout')),
            onTap: () {
              _confirmLogout(context);
            },
          ),
        ],
      ),
    );
  }
}
