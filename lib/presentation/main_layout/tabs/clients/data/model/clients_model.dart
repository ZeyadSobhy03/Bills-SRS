class ClientsModel {
  final String? id;
  final String? name;
  final String? phone;
  final int? number;
  final String? address;

  ClientsModel({this.id, this.name, this.phone, this.number,this.address});

  factory ClientsModel.fromJson(Map<String, dynamic> json) {
    return ClientsModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      number: json['number'] as int?,
      address: json['address'] as String?
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'address': address,
  };
}
