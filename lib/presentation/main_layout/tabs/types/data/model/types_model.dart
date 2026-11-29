class TypesModel {
  final String? id;
  final String companyId;
  final String? companyName; // بيجي من الـ join
  final String name;
  final String? notes;

  const TypesModel({
    this.id,
    required this.companyId,
    this.companyName,
    required this.name,
    this.notes,
  });

  factory TypesModel.fromJson(Map<String, dynamic> json) => TypesModel(
    id: json['id'] as String,
    companyId: json['company_id'] as String,
    companyName: (json['companies'] as Map<String, dynamic>?)?['name'] as String?,
    name: json['name'] as String,
    notes: json['notes'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'company_id': companyId,
    'name': name.trim(),
    'notes': (notes == null || notes!.trim().isEmpty) ? null : notes!.trim(),
  };
}
class CompanyOption {
  final String id;
  final String name;
  const CompanyOption({required this.id, required this.name});
  factory CompanyOption.fromJson(Map<String, dynamic> json) => CompanyOption(
    id: json['id'] as String,
    name: json['name'] as String,
  );
}