import 'address.dart';
import 'geo.dart';

class User {
  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.company,
  });

  final int id;
  final String name;
  final String username;
  final String email;
  final Address address;
  final String phone;
  final String? website;
  final ({String name, String catchPhrase}) company;

  factory User.fromJson(Map<String, dynamic> json) {
    final companyJson = json['company'] as Map<String, dynamic>;

    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
      phone: json['phone'] as String,
      website: json['website'] as String?,
      company: (
        name: companyJson['name'] as String,
        catchPhrase: companyJson['catchPhrase'] as String,
      ),
    );
  }

  factory User.draft({
    required String name,
    required String username,
    required String email,
  }) {
    return User(
      id: 0,
      name: name,
      username: username,
      email: email,
      address: const Address(
        street: '',
        suite: '',
        city: '',
        zipcode: '',
        geo: Geo(lat: 0, lng: 0),
      ),
      phone: '',
      website: null,
      company: (name: '', catchPhrase: ''),
    );
  }

  String get phoneDigits {
    return phone.replaceAll(RegExp(r'[^0-9+]'), '');
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'address': address.toJson(),
      'phone': phone,
      'website': website,
      'company': {'name': company.name, 'catchPhrase': company.catchPhrase},
    };
  }

  @override
  bool operator ==(Object other) {
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
