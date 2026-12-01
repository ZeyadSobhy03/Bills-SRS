import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/main_layout.dart';

import '../../../presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoices_list_page.dart';

class RoutesManger {
  static const String mainLayout = '/mainLayout';
  static const String invoicesListPage ='/invoicesListPage';

static  Route router(RouteSettings settings) {
    switch (settings.name) {
      case mainLayout:
        return MaterialPageRoute(builder: (context) => MainLayout());


      case invoicesListPage:
        return MaterialPageRoute(builder: (context) => InvoicesListPage());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No Route Found'))),
        );
    }
  }
}
