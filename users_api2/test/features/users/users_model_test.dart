import 'package:flutter_test/flutter_test.dart';
import 'package:users_api2/features/users/users_model.dart';
import 'package:users_api2/core/api/api_exception.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  group('UsersModel', () {
    test('loads users successfully', () async {
      final repo = FakeUserRepository();
      final model = UsersModel(repo);

      await model.load();

      expect(model.items.length, 2);
      expect(model.items.first.name, 'Alex Johnson');
      expect(model.isLoading, false);
      expect(model.error, isNull);
    });

    test('handles connection error', () async {
      final repo = FakeUserRepository(fail: true);
      final model = UsersModel(repo);

      await model.load();

      expect(model.items, isEmpty);
      expect(model.error, isA<NoConnectionException>());
      expect(model.isLoading, false);
    });
  });
}
