import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:users_api2/core/env.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<PackageInfo> getPackageInfo() {
    return PackageInfo.fromPlatform();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: getPackageInfo(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text('Could not load app information'));
          }

          final info = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('App: ${info.appName}'),
                Text('Version: ${info.version}'),
                Text('Build number: ${info.buildNumber}'),
                Text(
                  'Build mode: ${kReleaseMode
                      ? 'release'
                      : kProfileMode
                      ? 'profile'
                      : 'debug'}',
                ),
                Text('Package: ${info.packageName}'),
                Text('Environment: ${Env.name}'),
                Text('API Host: ${Env.host}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
