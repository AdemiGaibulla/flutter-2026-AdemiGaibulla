import 'dart:convert';

import 'package:users_api2/core/api/api_client.dart';
import 'package:users_api2/core/api/api_exception.dart';

import 'models/user.dart';
import 'users_cache.dart';

class UsersResult {
  UsersResult({required this.items, required this.fromCache});

  final List<User> items;
  final bool fromCache;
}

class UserRepository {
  UserRepository(this._api) : _cache = UsersCache();
  final ApiClient _api;
  final UsersCache _cache;

  Future<UsersResult> getAll() async {
    try {
      final response = await _api.get(Uri.https(_api.host, '/users'));

      final data = _api.decode(response) as List;

      final users = data
          .map((json) => User.fromJson(json as Map<String, dynamic>))
          .toList();

      await _cache.save(users);

      return UsersResult(items: users, fromCache: false);
    } on NoConnectionException {
      final cached = await _cache.load();

      if (cached != null) {
        return UsersResult(items: cached, fromCache: true);
      }

      rethrow;
    } on TypeError catch (e) {
      throw BadResponseException('users: $e');
    }
  }

  Future<User> getById(int id) async {
    final response = await _api.get(Uri.https(_api.host, '/users/$id'));

    try {
      final data = _api.decode(response) as Map<String, dynamic>;
      return User.fromJson(data);
    } on TypeError catch (e) {
      throw BadResponseException('users/$id: $e');
    }
  }

  Future<User> create(User draft) async {
    final body = jsonEncode({
      'name': draft.name,
      'username': draft.username,
      'email': draft.email,
    });

    final response = await _api.post(
      Uri.https(_api.host, '/users'),
      body: body,
    );

    if (response.statusCode != 201) {
      throw BadResponseException('Expected 201, got ${response.statusCode}');
    }

    try {
      final data = _api.decode(response) as Map<String, dynamic>;

      final userData = draft.toJson();
      userData.addAll(data);

      return User.fromJson(userData);
    } on TypeError catch (e) {
      throw BadResponseException('users: $e');
    }
  }
}
