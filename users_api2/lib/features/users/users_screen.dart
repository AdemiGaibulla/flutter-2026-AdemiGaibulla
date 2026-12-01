import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'users_model.dart';

import 'package:users_api2/core/api/api_exception.dart';
import 'package:users_api2/features/settings/settings_model.dart';
import 'package:users_api2/features/auth/auth_model.dart';
import 'package:users_api2/features/auth/login_screen.dart';

import 'widgets/users_error_view.dart';
import 'widgets/users_header.dart';
import 'widgets/users_empty_view.dart';
import 'widgets/users_list_view.dart';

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
      appBar: const UsersHeader(),
      body: Builder(
        builder: (context) {
          if (model.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (model.error != null) {
            return UsersErrorView(
              message: getErrorMessage(model.error!),
              onRetry: model.load,
            );
          } else {
            return RefreshIndicator(
              onRefresh: model.refresh,
              child: users.isEmpty
                  ? const UsersEmptyView()
                  : UsersListView(users: users, fromCache: model.fromCache),
            );
          }
        },
      ),
    );
  }
}
