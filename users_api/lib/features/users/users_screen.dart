import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'users_model.dart';

import 'package:users_api/core/api/api_exception.dart';

import 'user_detail_screen.dart';
import 'new_user_screen.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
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
              child: ListView.builder(
                itemCount: model.items.length,
                itemBuilder: (context, index) {
                  final user = model.items[index];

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
                },
              ),
            );
          }
        },
      ),
    );
  }
}
