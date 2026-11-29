import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/item_model.dart';

class SalesReportRow {
  final String billNumber;
  final DateTime date;
  final String client;
  final String clientId;
  final double net;
  final double paid;

  const SalesReportRow({
    required this.billNumber,
    required this.date,
    required this.client,
    required this.clientId,
    required this.net,
    required this.paid,
  });

  double get rest => net - paid;

  factory SalesReportRow.fromInvoice(InvoiceModel i) => SalesReportRow(
    billNumber: '${i.billNumber ?? ''}',
    date: i.billDate,
    client: i.clientName ?? '',
    clientId: i.clientId,
    net: i.net,
    paid: i.paidUp,
  );
}