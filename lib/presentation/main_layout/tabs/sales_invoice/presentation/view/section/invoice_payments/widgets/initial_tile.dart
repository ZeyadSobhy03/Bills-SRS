import 'package:material_ui/material_ui.dart';
import 'package:project/core/ex/date_time_extensions.dart';
import 'package:project/core/ex/double_extensions.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/item_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoice_payments/widgets/time_line_row.dart';

class InitialTile extends StatelessWidget {
  const InitialTile({super.key, required this.inv, required this.amount, required this.restAfter});

  final InvoiceModel inv;
  final double amount;
  final double restAfter;
  @override
  Widget build(BuildContext context) {
    return TimeLineRow(
      icon: Icons.receipt_long_outlined,
      title: '+ ${amount.toFormattedString()}',
      date: inv.billDate.toFormattedDate(),
      restAfter: restAfter,
      isLast: true,
    );
  }
}
