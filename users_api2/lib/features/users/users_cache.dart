import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'models/user.dart';

class UsersCache {
  Future<File> get _file async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/users.json');
  }

  Future<void> save(List<User> users) async {
    final file = await _file;

    final json = jsonEncode([for (final user in users) user.toJson()]);

    await file.writeAsString(json);
  }

  Future<List<User>?> load() async {
    final file = await _file;

    if (!await file.exists()) {
      return null;
    }

    final content = await file.readAsString();
    final List<dynamic> decoded = jsonDecode(content);

    return decoded
        .map((json) => User.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
