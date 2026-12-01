import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoices_table.dart';

import '../../../../../../../core/DI/injection.dart';
import '../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../core/resources/widgets/show_feed_back.dart';
import '../../../data/model/item_model.dart';
import '../../view_model/invoice_payments_view_model.dart';
import '../../view_model/invoices_view_model.dart';
import '../dialogs/invoice_dialogs.dart';
import 'invoice_payments/invoice_payments_page.dart';

class InvoicesListPage extends StatefulWidget {
  const InvoicesListPage({super.key});

  @override
  State<InvoicesListPage> createState() => _InvoicesListPageState();
}

class _InvoicesListPageState extends State<InvoicesListPage> {
  late final InvoicesCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<InvoicesCubit>();
    _cubit.init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _confirmDelete(InvoiceModel inv) async {
    final ok = await confirmDeleteInvoice(context, inv.billNumber);
    if (!ok || !mounted) return;
    _cubit.delete(inv.id!);
    if (!mounted) return;
    showFeedback(
      asset: LottieManger.success,
      fallbackIcon: Icons.check_circle_outline,
      color: ColorManger.green,
      text: "Invoice deleted successfully",
      context: context,
    );
  }

  void _edit(InvoiceModel inv) {
    _cubit.requestEdit(inv);
    Navigator.of(context).pop();
  }


  Future<void> _openPayments(InvoiceModel inv) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: _cubit),
            BlocProvider(create: (_) => getIt<InvoicePaymentsCubit>()),
          ],
          child: InvoicePaymentsPage(invoice: inv),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManger.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: ColorManger.white,
        title: CustomText(text: 'Invoices', style: Style.logo17),
      ),
      body: BlocBuilder<InvoicesCubit, InvoicesState>(
        buildWhen: (p, c) => p.invoices != c.invoices,
        builder: (context, state) => Padding(
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: InvoicesTable(
              invoices: state.invoices,
              onEdit: _edit,
              onDelete: _confirmDelete,
              onPay: _openPayments,
              onHistory: _openPayments,
            ),
          ),
        ),
      ),
    );
  }
}