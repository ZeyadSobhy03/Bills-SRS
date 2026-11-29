import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/item_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/data_source/sales_report_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/model/sales_report_row.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: SalesReportRemoteDataSource)
class SalesReportSupabaseDataSource implements SalesReportRemoteDataSource {
  final supabase = Supabase.instance.client;

  String _d(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Future<List<SalesReportRow>> getSalesReport(
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final response = await supabase
          .from('invoices')
          .select(
        'id, bill_number, bill_date, client_id, bills_total, '
            'percent_discount, value_discount, net, paid_up, rest, clients(name)',
      )
          .gte('bill_date', _d(startDate))
          .lte('bill_date', _d(endDate))
          .order('bill_date', ascending: false);

      return response
          .map<SalesReportRow>(
              (e) => SalesReportRow.fromInvoice(InvoiceModel.fromJson(e)))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }
}