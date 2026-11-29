class UnitsModel {
  String? id;
  String name;
  String? notes;

  UnitsModel({ this.id, required this.name,  this.notes});

  factory UnitsModel.fromJson(Map<String, dynamic> json) {
    return UnitsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      notes: (json['notes'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'name': name, 'notes': notes};
}
