import 'package:material_ui/material_ui.dart';
import 'package:project/core/ex/date_time_extensions.dart';
import 'package:project/core/ex/double_extensions.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/data/model/invoice_payments/invoice_payment_model.dart';
import 'time_line_row.dart';

class PaymentTile extends StatelessWidget {
  const PaymentTile({
    super.key,
    required this.p,
    required this.restAfter,
    required this.isLast,
  });

  final InvoicePaymentModel p;
  final double restAfter;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return TimeLineRow(
      icon: Icons.south_west_rounded,
      title: '+ ${p.amount.toFormattedString()}',
      date: p.paymentDate.toFormattedDate(),
      restAfter: restAfter,
      isLast: isLast,
    );
  }
}