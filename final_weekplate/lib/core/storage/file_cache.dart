import 'dart:io';

import 'package:path_provider/path_provider.dart';

class FileCache {
  Future<File> _getFile(String name) async {
    final directory = await getApplicationDocumentsDirectory();

    return File('${directory.path}/$name.json');
  }

  Future<void> save(
      String name,
      String data,
      ) async {
    final file = await _getFile(name);
    await file.writeAsString(data);
  }

  Future<String?> read(String name) async {
    final file = await _getFile(name);

    if (await file.exists()) {
      return file.readAsString();
    }

    return null;
  }

  Future<void> delete(String name) async {
    final file = await _getFile(name);

    if (await file.exists()) {
      await file.delete();
    }
  }
}
