// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../presentation/main_layout/tabs/clients/data/data_source/clients_remote_data_source.dart'
    as _i392;
import '../../presentation/main_layout/tabs/clients/data/data_source/clients_supabase_data_source.dart'
    as _i430;
import '../../presentation/main_layout/tabs/clients/data/repositories/clients_repositories.dart'
    as _i665;
import '../../presentation/main_layout/tabs/clients/data/repositories/clients_repositories_imp.dart'
    as _i252;
import '../../presentation/main_layout/tabs/clients/domain/use_case/clients_use_case.dart'
    as _i800;
import '../../presentation/main_layout/tabs/clients/presentation/view_model/clients_view_model.dart'
    as _i163;
import '../../presentation/main_layout/tabs/company_data/data/data_source/company_data_remote_data_source.dart'
    as _i76;
import '../../presentation/main_layout/tabs/company_data/data/data_source/company_data_supabase_data_source.dart'
    as _i103;
import '../../presentation/main_layout/tabs/company_data/data/repositories/company_data_repositories.dart'
    as _i264;
import '../../presentation/main_layout/tabs/company_data/data/repositories/company_data_repositories_imp.dart'
    as _i995;
import '../../presentation/main_layout/tabs/company_data/domain/use_case/company_data_use_case.dart'
    as _i963;
import '../../presentation/main_layout/tabs/company_data/presentation/view_model/company_data_view_model.dart'
    as _i492;
import '../../presentation/main_layout/tabs/items/data/data_source/items_remote_data_source.dart'
    as _i1011;
import '../../presentation/main_layout/tabs/items/data/data_source/items_supabase_data_source.dart'
    as _i456;
import '../../presentation/main_layout/tabs/items/data/repositories/items_repositories.dart'
    as _i886;
import '../../presentation/main_layout/tabs/items/data/repositories/items_repositories_imp.dart'
    as _i978;
import '../../presentation/main_layout/tabs/items/domain/use_case/item_use_case.dart'
    as _i476;
import '../../presentation/main_layout/tabs/items/presentation/view_model/items_view_model.dart'
    as _i678;
import '../../presentation/main_layout/tabs/sales_invoice/data/data_source/invoice_payments/invoice_payments_remote_data_source.dart'
    as _i470;
import '../../presentation/main_layout/tabs/sales_invoice/data/data_source/invoice_payments/invoice_payments_supabase_data_source.dart'
    as _i409;
import '../../presentation/main_layout/tabs/sales_invoice/data/data_source/invoices_remote_data_source.dart'
    as _i326;
import '../../presentation/main_layout/tabs/sales_invoice/data/data_source/invoices_supabase_data_source.dart'
    as _i824;
import '../../presentation/main_layout/tabs/sales_invoice/data/repositories/invoice_payments/invoice_payments_remote_repositories.dart'
    as _i507;
import '../../presentation/main_layout/tabs/sales_invoice/data/repositories/invoice_payments/invoice_payments_remote_repositories_imp.dart'
    as _i566;
import '../../presentation/main_layout/tabs/sales_invoice/data/repositories/invoices_repositories.dart'
    as _i454;
import '../../presentation/main_layout/tabs/sales_invoice/data/repositories/invoices_repositories_imp.dart'
    as _i263;
import '../../presentation/main_layout/tabs/sales_invoice/domain/use_case/invoice_payments/invoice_payments_remote_use_case.dart'
    as _i99;
import '../../presentation/main_layout/tabs/sales_invoice/domain/use_case/invoices_use_case.dart'
    as _i153;
import '../../presentation/main_layout/tabs/sales_invoice/presentation/view_model/invoice_payments_view_model.dart'
    as _i206;
import '../../presentation/main_layout/tabs/sales_invoice/presentation/view_model/invoices_view_model.dart'
    as _i233;
import '../../presentation/main_layout/tabs/sales_report/data/data_source/sales_report_remote_data_source.dart'
    as _i519;
import '../../presentation/main_layout/tabs/sales_report/data/data_source/sales_report_supabase_data_source.dart'
    as _i571;
import '../../presentation/main_layout/tabs/sales_report/data/repositories/sales_report_repositories.dart'
    as _i515;
import '../../presentation/main_layout/tabs/sales_report/data/repositories/sales_report_repositories_imp.dart'
    as _i423;
import '../../presentation/main_layout/tabs/sales_report/domain/use_case/sales_report_use_case.dart'
    as _i266;
import '../../presentation/main_layout/tabs/sales_report/presentation/view_model/sales_report_view_model.dart'
    as _i1001;
import '../../presentation/main_layout/tabs/types/data/data_source/types_remote_data_source.dart'
    as _i615;
import '../../presentation/main_layout/tabs/types/data/data_source/types_supabase_data_source.dart'
    as _i1040;
import '../../presentation/main_layout/tabs/types/data/repositories/types_repositories.dart'
    as _i452;
import '../../presentation/main_layout/tabs/types/data/repositories/types_repositories_imp.dart'
    as _i703;
import '../../presentation/main_layout/tabs/types/domain/use_case/types_use_case.dart'
    as _i932;
import '../../presentation/main_layout/tabs/types/presentation/view_model/types_view_model.dart'
    as _i191;
import '../../presentation/main_layout/tabs/units/data/data_source/units_remote_data_source.dart'
    as _i203;
import '../../presentation/main_layout/tabs/units/data/data_source/units_supabase_data_source.dart'
    as _i565;
import '../../presentation/main_layout/tabs/units/data/repositories/units_repositories.dart'
    as _i466;
import '../../presentation/main_layout/tabs/units/data/repositories/units_repositories_imp.dart'
    as _i142;
import '../../presentation/main_layout/tabs/units/domain/use_case/units_use_case.dart'
    as _i258;
import '../../presentation/main_layout/tabs/units/presentation/view_model/units_view_model.dart'
    as _i294;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i326.InvoicesRemoteDataSource>(
      () => _i824.InvoicesSupabaseDataSource(),
    );
    gh.lazySingleton<_i519.SalesReportRemoteDataSource>(
      () => _i571.SalesReportSupabaseDataSource(),
    );
    gh.lazySingleton<_i470.InvoicePaymentsRemoteDataSource>(
      () => _i409.InvoicePaymentsSupabaseDataSource(),
    );
    gh.lazySingleton<_i392.ClientsRemoteDataSource>(
      () => _i430.ClientsSupabaseDataSource(),
    );
    gh.lazySingleton<_i507.InvoicePaymentsRemoteRepositories>(
      () => _i566.InvoicePaymentsRemoteRepositoriesImp(
        remoteDataSource: gh<_i470.InvoicePaymentsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i76.CompanyDataRemoteDataSource>(
      () => _i103.CompanyDataSupabaseDataSource(),
    );
    gh.lazySingleton<_i203.UnitsRemoteDataSource>(
      () => _i565.UnitsSupabaseDataSource(),
    );
    gh.lazySingleton<_i1011.ItemsRemoteDataSource>(
      () => _i456.ItemsSupabaseDataSource(),
    );
    gh.lazySingleton<_i515.SalesReportRepositories>(
      () => _i423.SalesReportRepositoriesImp(
        salesReportRemoteDataSource: gh<_i519.SalesReportRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i615.TypesRemoteDataSource>(
      () => _i1040.TypesSupabaseDataSource(),
    );
    gh.lazySingleton<_i466.UnitsRepositories>(
      () => _i142.UnitsRepositoriesImp(
        remoteDataSource: gh<_i203.UnitsRemoteDataSource>(),
      ),
    );
    gh.factory<_i266.SalesReportUseCase>(
      () => _i266.SalesReportUseCase(
        salesReportRepositories: gh<_i515.SalesReportRepositories>(),
      ),
    );
    gh.lazySingleton<_i264.CompanyDataRepositories>(
      () => _i995.CompanyDataRepositoriesImp(
        remoteDataSource: gh<_i76.CompanyDataRemoteDataSource>(),
      ),
    );
    gh.factory<_i258.UnitsUseCase>(
      () =>
          _i258.UnitsUseCase(unitsRepositories: gh<_i466.UnitsRepositories>()),
    );
    gh.lazySingleton<_i454.InvoicesRepository>(
      () => _i263.InvoicesRepositoriesImp(
        remoteDataSource: gh<_i326.InvoicesRemoteDataSource>(),
      ),
    );
    gh.factory<_i1001.SalesReportCubit>(
      () => _i1001.SalesReportCubit(useCase: gh<_i266.SalesReportUseCase>()),
    );
    gh.lazySingleton<_i886.ItemsRepositories>(
      () => _i978.ItemsRepositoriesImp(
        remoteDataSource: gh<_i1011.ItemsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i665.ClientsRepositories>(
      () => _i252.ClientsRepositoriesImp(
        remoteDataSource: gh<_i392.ClientsRemoteDataSource>(),
      ),
    );
    gh.factory<_i99.InvoicePaymentsRemoteUseCase>(
      () => _i99.InvoicePaymentsRemoteUseCase(
        invoicePaymentsRemoteRepositories:
            gh<_i507.InvoicePaymentsRemoteRepositories>(),
      ),
    );
    gh.lazySingleton<_i452.TypesRepositories>(
      () => _i703.TypesRepositoriesImp(
        remoteDataSource: gh<_i615.TypesRemoteDataSource>(),
      ),
    );
    gh.factory<_i800.ClientsUseCase>(
      () => _i800.ClientsUseCase(
        clientsRepositories: gh<_i665.ClientsRepositories>(),
      ),
    );
    gh.factory<_i932.TypesUseCase>(
      () =>
          _i932.TypesUseCase(typesRepositories: gh<_i452.TypesRepositories>()),
    );
    gh.factory<_i294.UnitsCubit>(
      () => _i294.UnitsCubit(unitsUseCase: gh<_i258.UnitsUseCase>()),
    );
    gh.factory<_i476.ItemUseCase>(
      () => _i476.ItemUseCase(itemsRepositories: gh<_i886.ItemsRepositories>()),
    );
    gh.factory<_i963.CompanyDataUseCase>(
      () => _i963.CompanyDataUseCase(
        companyDataRepositories: gh<_i264.CompanyDataRepositories>(),
      ),
    );
    gh.factory<_i191.TypesCubit>(
      () => _i191.TypesCubit(typesUseCase: gh<_i932.TypesUseCase>()),
    );
    gh.factory<_i206.InvoicePaymentsCubit>(
      () => _i206.InvoicePaymentsCubit(
        useCase: gh<_i99.InvoicePaymentsRemoteUseCase>(),
      ),
    );
    gh.factory<_i153.InvoicesUseCase>(
      () => _i153.InvoicesUseCase(
        invoicesRepository: gh<_i454.InvoicesRepository>(),
      ),
    );
    gh.factory<_i163.ClientsCubit>(
      () => _i163.ClientsCubit(clientsUseCase: gh<_i800.ClientsUseCase>()),
    );
    gh.factory<_i492.CompanyDataCubit>(
      () => _i492.CompanyDataCubit(
        companyDataUseCase: gh<_i963.CompanyDataUseCase>(),
      ),
    );
    gh.factory<_i678.ItemsCubit>(
      () => _i678.ItemsCubit(itemUseCase: gh<_i476.ItemUseCase>()),
    );
    gh.factory<_i233.InvoicesCubit>(
      () => _i233.InvoicesCubit(useCase: gh<_i153.InvoicesUseCase>()),
    );
    return this;
  }
}
