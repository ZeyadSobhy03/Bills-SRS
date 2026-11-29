import '../../../clients/data/model/clients_model.dart';
import '../model/item_model.dart';

abstract class InvoicesRemoteDataSource {
  Future<int> addInvoice(InvoiceModel invoice);
  Future<void> deleteInvoice(String id);
  Future<int> updateInvoice(InvoiceModel invoice);
  Future<List<InvoiceModel>> getAllInvoices();
  Future<List<InvoiceLine>> getInvoiceLines(String invoiceId);
  Future<List<ClientsModel>> getAllClients();
  Future<List<InvoiceItem>> getAllItems();
}