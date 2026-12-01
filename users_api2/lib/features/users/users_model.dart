import 'package:flutter/foundation.dart';

import 'models/user.dart';
import 'user_repository.dart';

import 'package:users_api2/core/api/api_exception.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repository);
  final UserRepository _repository;
  List<User> items = [];
  bool isLoading = false;
  bool fromCache = false;
  ApiException? error;

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    fromCache = false;

    try {
      final result = await _repository.getAll();

      items = result.items;
      fromCache = result.fromCache;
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
