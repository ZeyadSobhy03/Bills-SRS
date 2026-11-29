import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/repositories/sales_report_repositories.dart';

import '../../data/model/sales_report_row.dart';
@injectable
class SalesReportUseCase {
  final SalesReportRepositories salesReportRepositories;

  SalesReportUseCase({required this.salesReportRepositories});

  Future<List<SalesReportRow>> getSalesReport(
    DateTime startDate,
    DateTime endDate,
  ) {
    return salesReportRepositories.getSalesReport(startDate, endDate);
  }
}
