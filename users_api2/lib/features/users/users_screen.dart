import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'users_model.dart';

import 'package:users_api2/core/api/api_exception.dart';

import 'user_detail_screen.dart';
import 'new_user_screen.dart';

import 'package:users_api2/features/settings/settings_screen.dart';
import 'package:users_api2/features/settings/settings_model.dart';
import 'package:users_api2/features/auth/auth_model.dart';
import 'package:users_api2/features/auth/login_screen.dart';
import 'package:users_api2/features/profile/profile_screen.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  String getErrorMessage(ApiException error) {
    return switch (error) {
      NoConnectionException() => 'No internet connection',
      ServerException() => 'Server error',
      NotFoundException() => 'User not found',
      UnauthorizedException() => 'Unauthorized',
      BadResponseException() => 'Invalid server response',
    };
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;
    final signedIn = context.watch<AuthModel>().signedIn;

    final users = city == null
        ? model.items
        : model.items.where((u) => u.address.city == city).toList();

    if (!signedIn) {
      return const LoginScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NewUserScreen()),
              );
            },
            child: const Text('New user'),
          ),
        ],
      ),
      body: Builder(
        builder: (context) {
          if (model.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (model.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(getErrorMessage(model.error!)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: model.load,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else {
            return RefreshIndicator(
              onRefresh: model.refresh,
              child: ListView(
                children: [
                  if (model.fromCache)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      color: Colors.indigo,
                      child: const Text(
                        'Saved data. No connection',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ...users.map((user) {
                    return ListTile(
                      title: Text(user.name),
                      subtitle: Text(user.address.city),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserDetailScreen(user: user),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
