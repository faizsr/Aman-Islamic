class AddressModel {
  final String? id;
  final String name;
  final String address;
  final String phone;
  final String pin;

  AddressModel({
    this.id,
    this.name = '',
    this.address = '',
    this.phone = '',
    this.pin = '',
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['_id'],
      name: json['name'],
      address: json['address'],
      phone: json['phone'],
      pin: json['pin'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': id,
      'name': name,
      'address': address,
      'phone': phone,
      'pin': pin,
    };
  }
}
