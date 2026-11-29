import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/repositories/invoices_repositories.dart';

import '../../../clients/data/model/clients_model.dart';
import '../../data/model/item_model.dart';
@injectable
class InvoicesUseCase {
  final InvoicesRepository invoicesRepository;

  InvoicesUseCase({required this.invoicesRepository});
  Future<int> addInvoice(InvoiceModel invoice){
    return invoicesRepository.addInvoice(invoice);
  }
  Future<void> deleteInvoice(String id){
    return invoicesRepository.deleteInvoice(id);
  }
  Future<List<InvoiceModel>> getAllInvoices(){
    return invoicesRepository.getAllInvoices();
  }
  Future<List<InvoiceLine>> getInvoiceLines(String invoiceId){
    return invoicesRepository.getInvoiceLines(invoiceId);
  }
  Future<List<ClientsModel>> getAllClients(){
    return invoicesRepository.getAllClients();
  }
  Future<List<InvoiceItem>> getAllItems(){
    return invoicesRepository.getAllItems();
  }
  Future<int> updateInvoice(InvoiceModel invoice){
    return invoicesRepository.updateInvoice(invoice);
  }


}
