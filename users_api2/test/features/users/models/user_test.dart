import 'package:flutter_test/flutter_test.dart';
import 'package:users_api2/features/users/models/user.dart';

void main() {
  group('User', () {
    test('fromJson parses JSON correctly', () {
      final json = {
        'id': 1,
        'name': 'Alex Johnson',
        'username': 'alex',
        'email': 'alex@example.com',
        'address': {
          'street': 'Main Street',
          'suite': 'Apt. 1',
          'city': 'Almaty',
          'zipcode': '050000',
          'geo': {'lat': '43.24', 'lng': '76.92'},
        },
        'phone': '123-456',
        'website': 'alex.dev',
        'company': {'name': 'Tech Company', 'catchPhrase': 'Building software'},
      };

      final user = User.fromJson(json);

      expect(user.id, 1);
      expect(user.name, 'Alex Johnson');
      expect(user.address.city, 'Almaty');
      expect(user.company.name, 'Tech Company');
    });

    test('toJson converts User to JSON', () {
      final user = User.fromJson({
        'id': 1,
        'name': 'Alex Johnson',
        'username': 'alex',
        'email': 'alex@example.com',
        'address': {
          'street': 'Main Street',
          'suite': 'Apt. 1',
          'city': 'Almaty',
          'zipcode': '050000',
          'geo': {'lat': '43.24', 'lng': '76.92'},
        },
        'phone': '123-456',
        'website': 'alex.dev',
        'company': {'name': 'Tech Company', 'catchPhrase': 'Building software'},
      });

      final json = user.toJson();

      expect(json['id'], 1);
      expect(json['name'], 'Alex Johnson');
      expect(json['address'], isA<Map<String, dynamic>>());
      expect(json['company']['name'], 'Tech Company');
    });
  });
}
