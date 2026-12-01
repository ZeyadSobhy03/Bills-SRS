import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';

import '../../../../../../../../../core/ex/date_time_extensions.dart';
import '../../../../../../../../../core/ex/double_extensions.dart';
import '../../../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../../../core/resources/style/style.dart';
import '../../../../../../../../../core/resources/widgets/show_feed_back.dart';
import '../../../../../data/model/item_model.dart';
import '../../../../view_model/invoice_payments_view_model.dart';
import '../../../../view_model/invoices_view_model.dart';

class PayCard extends StatefulWidget {
  const PayCard({super.key, required this.inv});
  final InvoiceModel inv;

  @override
  State<PayCard> createState() => _PayCardState();
}

class _PayCardState extends State<PayCard> {

  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  DateTime _date = DateTime.now();

  late final InvoicePaymentsCubit _cubit;
  late final InvoicesCubit _invoicesCubit;

  InvoiceModel get _inv => _invoicesCubit.state.invoices
      .firstWhere((i) => i.id == widget.inv.id, orElse: () => widget.inv);

  @override
  void initState() {
    super.initState();
    _cubit = context.read<InvoicePaymentsCubit>();
    _invoicesCubit = context.read<InvoicesCubit>();
    _setAmount(widget.inv.rest);
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _setAmount(double v) {
    _amount.text = v.toFormattedString();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Colors.blue,
            onPrimary: Colors.white,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pay() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = double.parse(double.parse(_amount.text).toStringAsFixed(2));

    final ok = await _cubit.payInvoice(
      invoiceId: widget.inv.id!,
      amount: amount,
      date: _date,
    );
    if (!mounted) return;

    if (ok) {
      await _invoicesCubit.refreshInvoices();
      await _cubit.loadPayments(widget.inv.id!, silent: true);

      if (!mounted) return;

      // Reset form first
      _formKey.currentState?.reset();

      // Then update amount with latest remaining
      _setAmount(_inv.rest);

      setState(() => _date = DateTime.now());

      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        color: ColorManger.green,
        text: 'Payment saved successfully',
        context: context,
      );
    } else {
      showFeedback(
        asset: LottieManger.error,
        fallbackIcon: Icons.error_outline,
        color: ColorManger.error,
        text: _cubit.state.error ?? 'Payment failed',
        context: context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final inv = widget.inv;

    if (inv.rest <= 0) return const _FullyPaidCard();

    return BlocListener<InvoicesCubit, InvoicesState>(
      listenWhen: (previous, current) {
        final oldInvoice = previous.invoices.firstWhere(
          (i) => i.id == widget.inv.id,
          orElse: () => widget.inv,
        );

        final newInvoice = current.invoices.firstWhere(
          (i) => i.id == widget.inv.id,
          orElse: () => widget.inv,
        );

        return oldInvoice.rest != newInvoice.rest;
      },
      listener: (context, state) {


        final updatedInvoice = state.invoices.firstWhere(
              (i) => i.id == widget.inv.id,
          orElse: () => widget.inv,
        );


        _amount.text = updatedInvoice.rest.toFormattedString();

      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE6E9F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('New Payment',
                  style: Style.bold12tableHeader.copyWith(fontSize: 15)),
              const SizedBox(height: 14),
              CustomTextFormedFiled(
                labelWidth: 60,

                label: 'Amount',
                controller: _amount,
                keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                ],
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Enter a valid amount';
                  if (n > _inv.rest + 0.001) {
                    return 'Exceeds remaining (${_inv.rest.toFormattedString()})';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              const SizedBox(height: 12),

              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(4),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                    border: OutlineInputBorder(),
                  ),
                  child: Text(_date.toFormattedDate()),
                ),
              ),
              const SizedBox(height: 12),
              const SizedBox(height: 16),
              BlocBuilder<InvoicePaymentsCubit, InvoicePaymentsState>(
                buildWhen: (p, c) => p.saving != c.saving,
                builder: (_, s) => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: ColorManger.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: s.saving ? null : _pay,
                    icon: s.saving
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                        : const Icon(Icons.check_rounded),
                    label: Text(s.saving ? 'Saving...' : 'Confirm Payment'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullyPaidCard extends StatelessWidget {
  const _FullyPaidCard();

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0E7C56);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6E9F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_rounded, color: green, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'This invoice is fully paid',
              style: Style.bold12tableHeader
                  .copyWith(fontSize: 15, color: green),
            ),
          ),
        ],
      ),
    );
  }
}