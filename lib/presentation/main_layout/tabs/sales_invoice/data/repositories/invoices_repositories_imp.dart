import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/item_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/repositories/invoices_repositories.dart';

import '../data_source/invoices_remote_data_source.dart';

@LazySingleton(as: InvoicesRepository)
class InvoicesRepositoriesImp implements InvoicesRepository {
  final InvoicesRemoteDataSource remoteDataSource;

  InvoicesRepositoriesImp({required this.remoteDataSource});

  @override
  Future<int> addInvoice(InvoiceModel invoice) {
    return remoteDataSource.addInvoice(invoice);
  }

  @override
  Future<void> deleteInvoice(String id) {
    return remoteDataSource.deleteInvoice(id);
  }

  @override
  Future<List<ClientsModel>> getAllClients() {
    return remoteDataSource.getAllClients();
  }

  @override
  Future<List<InvoiceModel>> getAllInvoices() {
    return remoteDataSource.getAllInvoices();
  }

  @override
  Future<List<InvoiceItem>> getAllItems() {
    return remoteDataSource.getAllItems();
  }

  @override
  Future<List<InvoiceLine>> getInvoiceLines(String invoiceId) {
    return remoteDataSource.getInvoiceLines(invoiceId);
  }

  @override
  Future<int> updateInvoice(InvoiceModel invoice) {
    return remoteDataSource.updateInvoice(invoice);
  }


}
