class InvoiceItem {
  final String? id;
  final String code;
  final String name;
  final String unit;
  final double price;

  const InvoiceItem(this.code, this.name, this.unit, this.price, {this.id});

  factory InvoiceItem.fromJson(Map<String, dynamic> json) => InvoiceItem(
    json['item_code'].toString(),
    json['name'] as String,
    (json['units'] as Map<String, dynamic>?)?['name'] as String? ?? '',
    (json['selling_price'] as num).toDouble(),
    id: json['id'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'item_code': code,
    'name': name,
    'unit': unit,
    'selling_price': price,
  };
}

class InvoiceLine {
  final String? id;
  final String itemId;
  final String code;
  final String name;
  final String unit;
  final int quantity;
  final double price;
  final double discount;

  const InvoiceLine({
    this.id,
    required this.itemId,
    required this.code,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.price,
    this.discount = 0,
  });

  factory InvoiceLine.fromItem(
    InvoiceItem item, {
    required int quantity,
    double? price,
    double discount = 0,
  }) => InvoiceLine(
    itemId: item.id!,
    code: item.code,
    name: item.name,
    unit: item.unit,
    quantity: quantity,
    price: price ?? item.price,
    discount: discount,
  );

  double get total => price * quantity;

  double get balance => total - discount;

  factory InvoiceLine.fromJson(Map<String, dynamic> json) {
    final item = json['items'] as Map<String, dynamic>? ?? {};
    return InvoiceLine(
      id: json['id'] as String?,
      itemId: json['item_id'] as String,
      name: item['name'] as String? ?? '',
      code: item['item_code']?.toString() ?? '',
      unit: (item['units'] as Map<String, dynamic>?)?['name'] as String? ?? '',
      quantity: (json['quantity'] as num).toInt(),
      price: (json['selling_price'] as num).toDouble(),
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'item_id': itemId,
    'quantity': quantity,
    'selling_price': price,
    'discount': discount,
  };
}

class InvoiceModel {
  final String? id;
  final int? billNumber;
  final DateTime billDate;
  final String clientId;
  final String? clientName;
  final double percentDiscount;
  final double valueDiscount;
  final double paidUp;
  final double billsTotal;
  final double net;
  final double rest;
  final List<InvoiceLine> lines;

  const InvoiceModel({
    this.id,
    this.billNumber,
    required this.billDate,
    required this.clientId,
    this.clientName,
    this.percentDiscount = 0,
    this.valueDiscount = 0,
    this.paidUp = 0,
    this.billsTotal = 0,
    this.net = 0,
    this.rest = 0,
    this.lines = const [],
  });

  // الشكل اللي update_invoice مستنياه
  Map<String, dynamic> toUpdateRpcParams() => {'p_id': id, ...toRpcParams()};

  // الشكل اللي create_invoice مستنياه
  Map<String, dynamic> toRpcParams() => {
    'p_bill_date': billDate.toIso8601String().split('T').first,
    'p_client_id': clientId,
    'p_percent': percentDiscount,
    'p_value': valueDiscount,
    'p_paid': paidUp,
    'p_items': lines.map((l) => l.toJson()).toList(),
  };

  factory InvoiceModel.fromJson(Map<String, dynamic> json) => InvoiceModel(
    id: json['id'] as String?,
    billNumber: (json['bill_number'] as num?)?.toInt(),
    billDate: DateTime.parse(json['bill_date'] as String),
    clientId: json['client_id'] as String,
    clientName: (json['clients'] as Map<String, dynamic>?)?['name'] as String?,
    percentDiscount: (json['percent_discount'] as num).toDouble(),
    valueDiscount: (json['value_discount'] as num).toDouble(),
    paidUp: (json['paid_up'] as num).toDouble(),
    billsTotal: (json['bills_total'] as num).toDouble(),
    net: (json['net'] as num).toDouble(),
    rest: (json['rest'] as num).toDouble(),
  );
}
