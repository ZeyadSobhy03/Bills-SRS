class ItemsModel {
  final String? id;
  final int? itemCode;
  final String name;
  final String? notes;
  final double sellingPrice;
  final double buyingPrice;

  final String companyId;
  final String typeId;
  final String? unitId;

  final String? companyName;
  final String? typeName;
  final String? unitName;

  const ItemsModel({
    this.id,
    this.itemCode,
    required this.name,
    this.notes,
    required this.sellingPrice,
    required this.buyingPrice,
    required this.companyId,
    required this.typeId,
    this.unitId,
    this.companyName,
    this.typeName,
    this.unitName,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) {
    return ItemsModel(
      id: json['id'] as String?,
      itemCode: json['item_code'] as int?,
      name: json['name'] as String,
      notes: json['notes'] as String?,
      sellingPrice: (json['selling_price'] as num).toDouble(),
      buyingPrice: (json['buying_price'] as num).toDouble(),
      companyId: json['company_id'] as String,
      typeId: json['type_id'] as String,
      unitId: json['unit_id'] as String?,
      companyName: json['companies']?['name'] as String?,
      typeName: json['types']?['name'] as String?,
      unitName: json['units']?['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'notes': notes,
    'selling_price': sellingPrice,
    'buying_price': buyingPrice,
    'company_id': companyId,
    'type_id': typeId,
    'unit_id': unitId,
  };
}