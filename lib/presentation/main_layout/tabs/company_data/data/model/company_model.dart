class CompanyModel {
  final String? id; // null وقت الإضافة، والداتابيز بتولّده
  final String name;
  final String? notes;

  CompanyModel({this.id, required this.name,  this.notes});

  /// للإضافة (من غير id)
  Map<String, dynamic> toJson() => {
    'name': name,
    'notes': notes,
  };

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json['id'] as String?,
      name: json['name'] as String,
      notes: (json['notes'] as String?) ?? '',
    );
  }
}