import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoice_payments/widgets/history_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoice_payments/widgets/pay_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoice_payments/widgets/summary_card.dart';

import '../../../../data/model/item_model.dart';
import '../../../view_model/invoice_payments_view_model.dart';
import '../../../view_model/invoices_view_model.dart';

class InvoicePaymentsPage extends StatefulWidget {
  const InvoicePaymentsPage({super.key, required this.invoice});
  final InvoiceModel invoice;

  @override
  State<InvoicePaymentsPage> createState() => _InvoicePaymentsPageState();
}

class _InvoicePaymentsPageState extends State<InvoicePaymentsPage> {
  @override
  void initState() {
    super.initState();
    context.read<InvoicePaymentsCubit>().loadPayments(widget.invoice.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.white,
      appBar: AppBar(
        backgroundColor: ColorManger.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManger.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: CustomText(
          text: 'Invoice #${widget.invoice.billNumber ?? ''} • Payments',
          style: Style.logo17,
        ),
      ),
      body: BlocBuilder<InvoicesCubit, InvoicesState>(
        buildWhen: (p, c) => p.invoices != c.invoices,
        builder: (context, state) {
          final inv = state.invoices.firstWhere(
                (i) => i.id == widget.invoice.id,
            orElse: () => widget.invoice,
          );

          return LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 900;
              final left = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SummaryCard(inv: inv),
                  const SizedBox(height: 16),
                  PayCard(inv: inv),
                ],
              );
              final right = HistoryCard(inv: inv);

              return SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: wide
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: left),
                    const SizedBox(width: 24),
                    Expanded(flex: 6, child: right),
                  ],
                )
                    : Column(children: [left, const SizedBox(height: 16), right]),
              );
            },
          );
        },
      ),
    );
  }
}