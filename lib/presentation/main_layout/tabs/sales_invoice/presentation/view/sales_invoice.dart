import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/expand_able_section.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/invoices_table.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/items_table.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/left_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/right_card.dart';

import '../../data/model/item_model.dart';
import '../view_model/invoices_view_model.dart';
import 'controller/invoice_form_controller.dart';
import 'dialogs/invoice_dialogs.dart';

class SalesInvoice extends StatefulWidget {
  const SalesInvoice({super.key});

  @override
  State<SalesInvoice> createState() => _SalesInvoiceState();
}

class _SalesInvoiceState extends State<SalesInvoice> {
  static const double _labelWidth = 140 + 16;
  static final _decimal = <TextInputFormatter>[
    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
  ];

  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  final _form = InvoiceFormController();
  late final InvoicesCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<InvoicesCubit>();
    final draft = _cubit.draft;
    if (draft != null) _form.restore(draft);
    _cubit.init();
  }

  @override
  void dispose() {
    _cubit.saveDraft(_form.hasData ? _form.toDraft() : null);
    _scrollController.dispose();
    _form.dispose();
    super.dispose();
  }

  // ───── helpers ─────
  String _dateText(DateTime? d) => d == null
      ? ''
      : '${d.month.toString().padLeft(2, '0')}/'
            '${d.day.toString().padLeft(2, '0')}/${d.year}';

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // ───── actions ─────
  Future<void> _pickDate() async {
    final picked = await pickInvoiceDate(context, _form.billDate);
    if (picked != null) _form.setDate(picked);
  }

  void _addItem() {
    final error = _form.addItem();
    if (error != null) _snack(error);
  }

  Future<void> _startEdit(InvoiceModel inv) async {
    final invoiceLines = await _cubit.getLines(inv.id!);
    if (!mounted) return;

    _form.loadForEdit(
      invoice: inv,
      invoiceLines: invoiceLines,
      client: _cubit.state.clients
          .where((c) => c.id == inv.clientId)
          .firstOrNull,
      allItems: _cubit.state.items,
    );

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _confirmDelete(InvoiceModel inv) async {
    final ok = await confirmDeleteInvoice(context, inv.billNumber);
    if (!ok || !mounted) return;
    if (_form.editing?.id == inv.id) _cancel();
    _cubit.delete(inv.id!);
  }

  void _cancel() {
    _formKey.currentState?.reset();
    _form.reset();
    _cubit.clearDraft();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      _form.setAllOpen(true);
      return;
    }
    final error = _form.validateForSave();
    if (error != null) {
      _snack(error);
      return;
    }
    final invoice = _form.buildInvoice();
    _form.isEditing ? _cubit.update(invoice) : _cubit.save(invoice);
  }

  // ───── sections ─────
  Widget _detailsSection(InvoicesState state) => ExpandableSection(
    title: 'Invoice Details',
    icon: Icons.receipt_long_outlined,
    expanded: _form.showDetails,
    onToggle: _form.toggleDetails,
    subtitle: Text(
      [
        if (_form.billDate != null) _dateText(_form.billDate),
        '${_form.lines.length} item${_form.lines.length == 1 ? '' : 's'}',
      ].join('  •  '),
    ),
    child: LeftCard(
      labelWidth: _labelWidth,
      decimal: _decimal,
      itemDiscountController: _form.itemDiscount,
      billDate: _form.billDate,
      dateText: _dateText(_form.billDate),
      onPickDate: _pickDate,
      billNumberController: _form.billNumber,
      clients: state.clients,
      selectedClient: _form.selectedClient,
      onClientChanged: _form.setClient,
      items: state.items,
      selectedItem: _form.selectedItem,
      onItemChanged: _form.setItem,
      sellPriceController: _form.sellPrice,
      quantityController: _form.quantity,
      lineTotalController: _form.lineTotal,
      onAdd: _addItem,
    ),
  );

  Widget _totalsSection() => ExpandableSection(
    title: 'Totals & Payment',
    icon: Icons.payments_outlined,
    expanded: _form.showTotals,
    onToggle: _form.toggleTotals,
    subtitle: ValueListenableBuilder<TextEditingValue>(
      valueListenable: _form.net,
      builder: (_, v, _) => Text('Net: ${v.text}'),
    ),
    child: RightCard(
      billsTotalController: _form.billsTotal,
      labelWidth: _labelWidth,
      netController: _form.net,
      paidController: _form.paid,
      percentDiscountController: _form.percentDiscount,
      restController: _form.rest,
      valueDiscountController: _form.valueDiscount,
      decimal: _decimal,
      onCancel: _cancel,
      onSave: _save,
    ),
  );

  Widget _header() => Row(
    children: [
      Expanded(
        child: CustomText(
          text: _form.isEditing
              ? 'Edit Invoice #${_form.editing!.billNumber}'
              : 'Sales Invoice',
          style: Style.logo17,
        ),
      ),
      TextButton.icon(
        onPressed: () => _form.setAllOpen(!_form.allOpen),
        icon: Icon(
          _form.allOpen ? Icons.unfold_less_rounded : Icons.unfold_more_rounded,
          color: ColorManger.primary,
        ),
        label: Text(
          _form.allOpen ? 'Hide all' : 'Show all',
          style: TextStyle(color: ColorManger.primary),
        ),
      ),
    ],
  );

  Widget _sections(InvoicesState state) => LayoutBuilder(
    builder: (context, c) {
      if (c.maxWidth < 900) {
        return Column(
          children: [
            _detailsSection(state),
            const SizedBox(height: 16),
            _totalsSection(),
          ],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _detailsSection(state)),
          const SizedBox(width: 24),
          Expanded(child: _totalsSection()),
        ],
      );
    },
  );

  void _onCubitMessage(BuildContext context, InvoicesState s) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(s.error ?? s.message!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: s.error != null ? ColorManger.red : ColorManger.green,
      ),
    );
    if (s.savedNumber != null) _cancel();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoicesCubit, InvoicesState>(
      listenWhen: (_, s) => s.message != null || s.error != null,
      listener: _onCubitMessage,
      builder: (context, state) {
        return ListenableBuilder(
          listenable: _form,
          builder: (context, _) => Padding(
            padding: const EdgeInsets.all(22),
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    const SizedBox(height: 16),
                    _sections(state),
                    const SizedBox(height: 24),
                    ItemsTable(
                      lines: _form.lines,
                      onRemove: _form.removeLine,
                      onEdit: (i) => _form.editLine(i, _cubit.state.items),
                    ),
                    const SizedBox(height: 24),
                    InvoicesTable(
                      invoices: state.invoices,
                      onEdit: _startEdit,
                      onDelete: _confirmDelete,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
