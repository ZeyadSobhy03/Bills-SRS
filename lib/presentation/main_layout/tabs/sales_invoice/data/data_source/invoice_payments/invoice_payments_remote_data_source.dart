import '../../model/invoice_payments/invoice_payment_model.dart';

abstract class InvoicePaymentsRemoteDataSource {
  Future<double> payInvoice({
    required String invoiceId,
    required double amount,
    DateTime? date,
    String? note,
  });

  Future<List<InvoicePaymentModel>> getPayments(String invoiceId);
}