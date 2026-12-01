import 'dart:io';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_api2/core/api/api_client.dart';
import 'package:users_api2/core/api/api_exception.dart';
import 'package:users_api2/features/users/http_user_repository.dart';

import '../../fakes/fake_token_store.dart';

void main() {
  group('HttpUserRepository', () {
    test('maps 404 to NotFoundException', () async {
      final client = MockClient((request) async {
        return http.Response('', 404);
      });

      final api = ApiClient(client: client, secureStore: FakeTokenStore());

      final repository = HttpUserRepository(api);

      await expectLater(
        repository.getById(1),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('maps 500 to ServerException', () async {
      final client = MockClient((request) async {
        return http.Response('', 500);
      });

      final api = ApiClient(client: client, secureStore: FakeTokenStore());

      final repository = HttpUserRepository(api);

      await expectLater(
        repository.getById(1),
        throwsA(
          isA<ServerException>().having((error) => error.status, 'status', 500),
        ),
      );
    });

    test('maps SocketException to NoConnectionException', () async {
      final client = MockClient((request) async {
        throw const SocketException('No connection');
      });

      final api = ApiClient(client: client, secureStore: FakeTokenStore());

      final repository = HttpUserRepository(api);

      await expectLater(
        repository.getById(1),
        throwsA(isA<NoConnectionException>()),
      );
    });
    test('maps invalid JSON types to BadResponseException', () async {
      final client = MockClient(
        (request) async => http.Response(
          jsonEncode({
            'id': 1,
            'name': 'Alex Johnson',
            'username': 'alex',
            'email': 'alex@example.com',
            'address': {
              'street': 'Main Street',
              'suite': 'Apt. 1',
              'city': 'Almaty',
              'zipcode': '050000',
              'geo': {'lat': 43.2389, 'lng': '-76.9455'},
            },
            'phone': '123',
            'website': 'example.com',
            'company': {'name': 'Example'},
          }),
          200,
        ),
      );

      final api = ApiClient(client: client, secureStore: FakeTokenStore());
      final repository = HttpUserRepository(api);

      await expectLater(
        repository.getById(1),
        throwsA(isA<BadResponseException>()),
      );
    });
  });
}
