import 'package:project/presentation/main_layout/tabs/sales_report/data/model/sales_report_row.dart';

abstract class SalesReportRemoteDataSource {
  Future<List<SalesReportRow>> getSalesReport(
    DateTime startDate,
    DateTime endDate,
  );
}
