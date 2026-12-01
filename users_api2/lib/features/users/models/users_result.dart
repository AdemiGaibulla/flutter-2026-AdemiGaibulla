import 'user.dart';

class UsersResult {
  UsersResult({required this.items, required this.fromCache});

  final List<User> items;
  final bool fromCache;
}
