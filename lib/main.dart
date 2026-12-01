import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/presentation/main_layout/tabs/clients/presentation/view_model/clients_view_model.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view_model/company_data_view_model.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view_model/items_view_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view_model/invoice_payments_view_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view_model/invoices_view_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/presentation/view_model/sales_report_view_model.dart';
import 'package:project/presentation/main_layout/tabs/types/presentation/view_model/types_view_model.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view_model/units_view_model.dart';
import 'package:project/presentation/my_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/DI/injection.dart';

const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const supabaseKey = String.fromEnvironment('SUPABASE_PUBLISHED_KEY');

void main() async {
  configureDependencies();
  await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseKey);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<CompanyDataCubit>()),
        BlocProvider(create: (context) => getIt<TypesCubit>()),

        BlocProvider(create: (context) => getIt<UnitsCubit>()),
        BlocProvider(create: (context) => getIt<ItemsCubit>()),
        BlocProvider(create: (context) => getIt<ClientsCubit>()),
        BlocProvider(create: (context) => getIt<InvoicesCubit>()),
        BlocProvider(create: (context) => getIt<SalesReportCubit>()),
        BlocProvider(create: (context) => getIt<InvoicePaymentsCubit>(),)
      ],
      child: const MyApp(),
    ),
  );
}
