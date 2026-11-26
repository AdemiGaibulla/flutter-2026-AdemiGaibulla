import 'package:flutter/foundation.dart';

import 'user.dart';
import 'user_repository.dart';

import 'package:users_api/core/api/api_exception.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repository);
  final UserRepository _repository;
  List<User> items = [];
  bool isLoading = false;
  ApiException? error;

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      items = await _repository.getAll();
    } on ApiException catch (e) {
      error = e;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await load();
  }

  Future<User> create(User draft) async {
    error = null;
    notifyListeners();

    try {
      final user = await _repository.create(draft);
      items.insert(0, user);
      notifyListeners();

      return user;
    } on ApiException catch (e) {
      error = e;
      notifyListeners();
      rethrow;
    }
  }
}
