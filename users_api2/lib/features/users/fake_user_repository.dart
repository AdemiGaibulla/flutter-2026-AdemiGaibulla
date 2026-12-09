import 'models/user.dart';
import 'models/address.dart';
import 'models/geo.dart';
import 'models/users_result.dart';
import 'user_repository.dart';

class FakeUserRepository implements UserRepository {
  final List<User> _users = [
    User(
      id: 1,
      name: 'John Doe',
      username: 'johndoe',
      email: 'john@example.com',
      address: const Address(
        street: 'Main Street',
        suite: 'Apt. 1',
        city: 'Almaty',
        zipcode: '050000',
        geo: Geo(lat: 43.2, lng: 76.9),
      ),
      phone: '+7 777 123 4567',
      website: 'john.com',
      company: (name: 'Fake Company', catchPhrase: 'Working together'),
    ),
  ];

  @override
  Future<UsersResult> getAll() async {
    return UsersResult(items: List.from(_users), fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    return _users.firstWhere((user) => user.id == id);
  }

  @override
  Future<User> create(User draft) async {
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

    _users.add(user);
    return user;
  }
}
