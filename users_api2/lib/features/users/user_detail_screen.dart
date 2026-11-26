import 'package:flutter/material.dart';

import 'user.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:users_api2/features/auth/auth_model.dart';
import 'package:url_launcher/url_launcher.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});
  final User user;

  Future<void> openLink(
      BuildContext context,
      Uri uri,
      ) async {
    final messenger = ScaffoldMessenger.of(context);
    final launched = await launchUrl(uri);

    if (!launched) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not open link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${user.name}'),
            Text('Username: ${user.username}'),
            Text('Email: ${user.email}'),
            Text('Phone: ${user.phone}'),
            Text('Website: ${user.website ?? 'Not specified'}'),
            Text('City: ${user.address.city}'),
            Text('Street: ${user.address.street}'),
            Text('Suite: ${user.address.suite}'),
            Text('Zipcode: ${user.address.zipcode}'),
            Text('Latitude: ${user.address.geo.lat}'),
            Text('Longitude: ${user.address.geo.lng}'),
            Text('Company: ${user.company}'),

            const SizedBox(height: 16),

            ListTile(
              leading: const Icon(Icons.email),
              title: Text(user.email),
              onTap: () =>
                  openLink(context, Uri(scheme: 'mailto', path: user.email)),
            ),

            ListTile(
              leading: const Icon(Icons.phone),
              title: Text(user.phone),
              onTap: () {
                final phoneDigits = user.phone.replaceAll(
                  RegExp(r'[^0-9+]'),
                  '',
                );

                openLink(context, Uri(scheme: 'tel', path: phoneDigits));
              },
            ),

            if (user.website != null && user.website!.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(user.website!),
                onTap: () {
                  final website = user.website!.startsWith('http')
                      ? user.website!
                      : 'https://${user.website}';

                  openLink(context, Uri.parse(website));
                },
              ),

            SizedBox(height: 16),
            if (kDebugMode)
              ElevatedButton(
                onPressed: () async {
                  final auth = context.read<AuthModel>();
                  final messenger = ScaffoldMessenger.of(context);

                  final token = await auth.store.readToken();

                  if (token == null || !context.mounted) return;

                  await Clipboard.setData(ClipboardData(text: token));

                  if (!context.mounted) return;

                  messenger.showSnackBar(
                    const SnackBar(content: Text('Token copied')),
                  );
                },
                child: const Text('Copy token'),
              ),
          ],
        ),
      ),
    );
  }
}
