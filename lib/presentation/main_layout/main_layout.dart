import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_label.dart';
import 'package:project/presentation/main_layout/tabs/clients/presentation/view/clients.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view/company_data.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/items.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/sales_invoice.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/presentation/view/sales_report.dart';
import 'package:project/presentation/main_layout/tabs/types/presentation/view/types.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view/units.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  final List<Widget> tabs = const [
    //   HomePage(),
    CompanyData(),
    Types(),
    Units(),
    Items(),
    Clients(),
    SalesInvoice(),
    SalesReport(),
  ];

  void _onSelect(int index, {required bool closeDrawer}) {
    setState(() => selectedIndex = index);
    if (closeDrawer) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final isWide = c.maxWidth >= 900;

        return Scaffold(
          backgroundColor: ColorManger.background,
          appBar: AppBar(
            backgroundColor: ColorManger.primary,
            foregroundColor: ColorManger.white,
            automaticallyImplyLeading: !isWide,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28),
                child: Center(
                  child: Text('Admin', style: Style.regular14header),
                ),
              ),
            ],
          ),
          drawer: isWide
              ? null
              : Drawer(
                  child: SideBar(
                    selectedIndex: selectedIndex,
                    onSelect: (i) => _onSelect(i, closeDrawer: true),
                  ),
                ),
          body: Row(
            children: [
              if (isWide)
                SizedBox(
                  width: 230,
                  child: SideBar(
                    selectedIndex: selectedIndex,
                    onSelect: (i) => _onSelect(i, closeDrawer: false),
                  ),
                ),
              Expanded(child: tabs[selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}

class SideBar extends StatelessWidget {
  const SideBar({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  static const List<String> labels = [
    'Company Data',
    'Types',
    'Units',
    'Items',
    'Clients',
    'Sales Invoice',
    'Sales Report',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorManger.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(10, 6, 10, 22),
            child: Text('BILLS SYSTEM', style: Style.logo17),
          ),
          for (int i = 0; i < labels.length; i++)
            CustomLabel(
              text: labels[i],
              isSelected: selectedIndex == i,
              onTap: () => onSelect(i),
            ),
        ],
      ),
    );
  }
}
