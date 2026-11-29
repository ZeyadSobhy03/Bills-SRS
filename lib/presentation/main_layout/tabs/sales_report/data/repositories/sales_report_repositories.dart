import '../model/sales_report_row.dart';

abstract class SalesReportRepositories {
  Future<List<SalesReportRow>> getSalesReport(
    DateTime startDate,
    DateTime endDate,
  );
}
