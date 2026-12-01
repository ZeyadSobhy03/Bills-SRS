import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/data_source/invoice_payments/invoice_payments_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/invoice_payments/invoice_payment_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/repositories/invoice_payments/invoice_payments_remote_repositories.dart';
@LazySingleton(as:  InvoicePaymentsRemoteRepositories)
class InvoicePaymentsRemoteRepositoriesImp implements InvoicePaymentsRemoteRepositories {
  final InvoicePaymentsRemoteDataSource remoteDataSource;
  InvoicePaymentsRemoteRepositoriesImp({required this.remoteDataSource});

  @override
  Future<List<InvoicePaymentModel>> getPayments(String invoiceId) {
    return remoteDataSource.getPayments(invoiceId);
  }

  @override
  Future<double> payInvoice({required String invoiceId, required double amount, DateTime? date, String? note}) {
    return remoteDataSource.payInvoice(invoiceId: invoiceId, amount: amount, date: date, note: note);
  }



}