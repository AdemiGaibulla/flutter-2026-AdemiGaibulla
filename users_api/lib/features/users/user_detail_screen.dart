import 'package:flutter/material.dart';

import 'user.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});
  final User user;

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
          ],
        ),
      ),
    );
  }
}
