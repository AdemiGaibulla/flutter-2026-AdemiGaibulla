import 'package:flutter/material.dart';

import '../models/user.dart';
import '../user_detail_screen.dart';

class UsersListView extends StatelessWidget {
  const UsersListView({
    super.key,
    required this.users,
    required this.fromCache,
  });

  final List<User> users;
  final bool fromCache;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        if (fromCache)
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
        ...users.map(
          (user) => ListTile(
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
          ),
        ),
      ],
    );
  }
}
