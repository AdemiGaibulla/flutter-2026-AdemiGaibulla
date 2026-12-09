import 'dart:convert';

import 'package:users_api2/core/api/api_client.dart';
import 'package:users_api2/core/api/api_exception.dart';

import 'models/user.dart';
import 'users_cache.dart';
import 'models/users_result.dart';
import 'user_repository.dart';

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api) : _cache = UsersCache();
  final ApiClient _api;
  final UsersCache _cache;

  @override
  Future<UsersResult> getAll() async {
    try {
      final response = await _api.get(Uri.parse('${_api.host}/users'));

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

  @override
  Future<User> getById(int id) async {
    final response = await _api.get(Uri.parse('${_api.host}/users/$id'));

    try {
      final data = _api.decode(response) as Map<String, dynamic>;
      return User.fromJson(data);
    } on TypeError catch (e) {
      throw BadResponseException('users/$id: $e');
    }
  }

  @override
  Future<User> create(User draft) async {
    final body = jsonEncode({
      'name': draft.name,
      'username': draft.username,
      'email': draft.email,
    });

    final response = await _api.post(
      Uri.parse('${_api.host}/users'),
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
