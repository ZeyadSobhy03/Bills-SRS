import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/repositories/invoice_payments/invoice_payments_remote_repositories.dart';

import '../../../data/model/invoice_payments/invoice_payment_model.dart';
@injectable
class InvoicePaymentsRemoteUseCase {
  final InvoicePaymentsRemoteRepositories invoicePaymentsRemoteRepositories;
  InvoicePaymentsRemoteUseCase({required this.invoicePaymentsRemoteRepositories});
  Future<double> payInvoice({
    required String invoiceId,
    required double amount,
    DateTime? date,
    String? note,
  }){
    return invoicePaymentsRemoteRepositories.payInvoice(
      invoiceId: invoiceId,
      amount: amount,
      date: date,
      note: note,
    );
  }

  Future<List<InvoicePaymentModel>> getPayments(String invoiceId){
    return invoicePaymentsRemoteRepositories.getPayments(invoiceId);
  }
}