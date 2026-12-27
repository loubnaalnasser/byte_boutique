class ProfileModel {
  ProfileModel({
    required this.address,
    required this.id,
    required this.email,
    required this.username,
    required this.password,
    required this.name,
    required this.phone,
    required this.version,
  });

  final AddressModel address;
  final int id;
  final String email;
  final String username;
  final String password;
  final NameModel name;
  final String phone;
  final int version;

  String get fullName => '${name.firstName} ${name.lastName}'.trim();

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      address: AddressModel.fromJson(
        (json['address'] as Map<String, dynamic>?) ?? const {},
      ),
      id: (json['id'] as num?)?.toInt() ?? 0,
      email: (json['email'] as String?) ?? '',
      username: (json['username'] as String?) ?? '',
      password: (json['password'] as String?) ?? '',
      name: NameModel.fromJson(
        (json['name'] as Map<String, dynamic>?) ?? const {},
      ),
      phone: (json['phone'] as String?) ?? '',
      version: (json['__v'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'address': address.toJson(),
    'id': id,
    'email': email,
    'username': username,
    'password': password,
    'name': name.toJson(),
    'phone': phone,
    '__v': version,
  };
}

class AddressModel {
  AddressModel({
    required this.geolocation,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  final GeolocationModel geolocation;
  final String city;
  final String street;
  final int number;
  final String zipcode;

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      geolocation: GeolocationModel.fromJson(
        (json['geolocation'] as Map<String, dynamic>?) ?? const {},
      ),
      city: (json['city'] as String?) ?? '',
      street: (json['street'] as String?) ?? '',
      number: (json['number'] as num?)?.toInt() ?? 0,
      zipcode: (json['zipcode'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'geolocation': geolocation.toJson(),
    'city': city,
    'street': street,
    'number': number,
    'zipcode': zipcode,
  };
}

class GeolocationModel {
  GeolocationModel({
    required this.lat,
    required this.long,
  });

  final String lat;
  final String long;

  factory GeolocationModel.fromJson(Map<String, dynamic> json) {
    return GeolocationModel(
      lat: (json['lat'] as String?) ?? '',
      long: (json['long'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'lat': lat,
    'long': long,
  };
}

class NameModel {
  NameModel({
    required this.firstName,
    required this.lastName,
  });

  final String firstName;
  final String lastName;

  factory NameModel.fromJson(Map<String, dynamic> json) {
    return NameModel(
      firstName: (json['firstname'] as String?) ?? '',
      lastName: (json['lastname'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'firstname': firstName,
    'lastname': lastName,
  };
}
