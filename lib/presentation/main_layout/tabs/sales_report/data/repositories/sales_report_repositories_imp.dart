import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/model/sales_report_row.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/repositories/sales_report_repositories.dart';

import '../data_source/sales_report_remote_data_source.dart';

@LazySingleton(as: SalesReportRepositories)
class SalesReportRepositoriesImp implements SalesReportRepositories {
  final SalesReportRemoteDataSource salesReportRemoteDataSource;

  SalesReportRepositoriesImp({required this.salesReportRemoteDataSource});

  @override
  Future<List<SalesReportRow>> getSalesReport(
    DateTime startDate,
    DateTime endDate,
  ) {
    return salesReportRemoteDataSource.getSalesReport(startDate, endDate);
  }
}
