import 'package:users_api2/core/api/api_exception.dart';
import 'package:users_api2/features/users/models/user.dart';
import 'package:users_api2/features/users/models/address.dart';
import 'package:users_api2/features/users/models/geo.dart';
import 'package:users_api2/features/users/models/users_result.dart';
import 'package:users_api2/features/users/user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  bool fail;
  final Duration delay;

  final List<User> _users = [
    User(
      id: 1,
      name: 'Alex Johnson',
      username: 'alex',
      email: 'alex@example.com',
      address: const Address(
        street: 'Main Street',
        suite: 'Apt. 1',
        city: 'Almaty',
        zipcode: '050000',
        geo: Geo(lat: 43.24, lng: 76.92),
      ),
      phone: '123-456',
      website: 'alex.dev',
      company: (name: 'Tech Company', catchPhrase: 'Building software'),
    ),
    User(
      id: 2,
      name: 'Sam Wilson',
      username: 'sam',
      email: 'sam@example.com',
      address: const Address(
        street: 'Second Street',
        suite: 'Apt. 2',
        city: 'Almaty',
        zipcode: '050001',
        geo: Geo(lat: 43.25, lng: 76.93),
      ),
      phone: '789-012',
      website: null,
      company: (name: 'Dev Company', catchPhrase: 'Creating solutions'),
    ),
  ];

  @override
  Future<UsersResult> getAll() async {
    if (delay != Duration.zero) {
      await Future.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }

    return UsersResult(items: _users, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    if (delay != Duration.zero) {
      await Future.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }

    return _users.firstWhere((user) => user.id == id);
  }

  @override
  Future<User> create(User draft) async {
    if (delay != Duration.zero) {
      await Future.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }

    final user = User(
      id: _users.length + 1,
      name: draft.name,
      username: draft.username,
      email: draft.email,
      address: draft.address,
      phone: draft.phone,
      website: draft.website,
      company: draft.company,
    );

    _users.insert(0, user);

    return user;
  }
}
