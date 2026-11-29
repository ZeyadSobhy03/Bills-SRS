import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/data_source/invoices_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/item_model.dart'; // InvoiceItem و InvoiceLine
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: InvoicesRemoteDataSource)
class InvoicesSupabaseDataSource implements InvoicesRemoteDataSource {
  final supabase = Supabase.instance.client;
  static const String updateInvoiceFunctionName = 'update_invoice';

  static const String invoiceTableName = 'invoices';
  static const String clientsTableName = 'clients';
  static const String itemsTableName = 'items';
  static const String invoiceItemsTableName = 'invoice_items';
  static const String createInvoiceFunctionName = 'create_invoice';

  @override
  Future<int> addInvoice(InvoiceModel invoice) async {
    if (invoice.lines.isEmpty) {
      throw AppException('Add at least one item to the invoice');
    }
    try {
      final number = await supabase.rpc(
        createInvoiceFunctionName,
        params: invoice.toRpcParams(),
      );
      return (number as num).toInt();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> deleteInvoice(String id) async {
    if (id.isEmpty) throw AppException('Invoice ID cannot be empty');
    try {
      await supabase.from(invoiceTableName).delete().eq('id', id);
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<InvoiceModel>> getAllInvoices() async {
    try {
      final response = await supabase
          .from(invoiceTableName)
          .select(
            'id, bill_number, bill_date, client_id, bills_total, '
            'percent_discount, value_discount, net, paid_up, rest, clients(name)',
          )
          .order('bill_number', ascending: false);
      debugPrint('Invoices response: $response');
      return response.map<InvoiceModel>(InvoiceModel.fromJson).toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<InvoiceLine>> getInvoiceLines(String invoiceId) async {
    try {
      final response = await supabase
          .from(invoiceItemsTableName)
          .select(
            'id, item_id, quantity, selling_price, discount, '
                'items(item_code, name, units(name))',
          )
          .eq('invoice_id', invoiceId);
      debugPrint('Invoice lines response: $response');
      return response.map<InvoiceLine>(InvoiceLine.fromJson).toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<ClientsModel>> getAllClients() async {
    try {
      final response = await supabase
          .from(clientsTableName)
          .select('id, number, name, phone, address')
          .order('name');
      return response.map<ClientsModel>(ClientsModel.fromJson).toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<int> updateInvoice(InvoiceModel invoice) async {
    if (invoice.id == null || invoice.id!.isEmpty) {
      throw AppException('Invoice ID cannot be empty');
    }
    if (invoice.lines.isEmpty) {
      throw AppException('Add at least one item to the invoice');
    }
    try {
      final number = await supabase.rpc(
        updateInvoiceFunctionName,
        params: invoice.toUpdateRpcParams(),
      );
      debugPrint('Updated invoice number: $number');
      return (number as num).toInt();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<InvoiceItem>> getAllItems() async {
    try {
      final response = await supabase
          .from(itemsTableName)
          .select('id, item_code, name, selling_price, units(name)')
          .order('name');

      debugPrint('Items response: $response');
      return response.map<InvoiceItem>(InvoiceItem.fromJson).toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }
}
