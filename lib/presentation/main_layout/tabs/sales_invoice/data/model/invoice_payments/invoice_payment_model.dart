class InvoicePaymentModel {
  final String? id;
  final String invoiceId;
  final double amount;
  final DateTime paymentDate;
  final String? note;

  const InvoicePaymentModel({
    this.id,
    required this.invoiceId,
    required this.amount,
    required this.paymentDate,
    this.note,
  });

  factory InvoicePaymentModel.fromJson(Map<String, dynamic> json) =>
      InvoicePaymentModel(
        id: json['id'] as String?,
        invoiceId: json['invoice_id'] as String,
        amount: (json['amount'] as num).toDouble(),
        paymentDate: DateTime.parse(json['payment_date'] as String),
        note: json['note'] as String?,
      );
}