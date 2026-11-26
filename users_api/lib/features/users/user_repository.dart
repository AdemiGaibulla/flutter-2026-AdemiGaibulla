import 'dart:convert';

import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';

import 'user.dart';

class UserRepository {
  UserRepository(this._api);
  final ApiClient _api;

  Future<List<User>> getAll() async {
    final response = await _api.get(Uri.https(_api.host, '/users'));

    try {
      final data = _api.decode(response) as List;

      return data
          .map((json) => User.fromJson(json as Map<String, dynamic>))
          .toList();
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
