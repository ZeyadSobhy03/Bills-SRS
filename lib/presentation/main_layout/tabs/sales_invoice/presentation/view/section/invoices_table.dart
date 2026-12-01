import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_card.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/item_model.dart';

class InvoicesTable extends StatefulWidget {
  const InvoicesTable({
    super.key,
    required this.invoices,
    required this.onEdit,
    required this.onDelete,
    required this.onPay,
    required this.onHistory,
  });

  final List<InvoiceModel> invoices;
  final ValueChanged<InvoiceModel> onEdit;
  final ValueChanged<InvoiceModel> onDelete;
  final ValueChanged<InvoiceModel> onPay;
  final ValueChanged<InvoiceModel> onHistory;

  static const _mobileBreakpoint = 600.0;
  static const _headerBg = ColorManger.white;
  static const _lineColor = Color(0xFFE6E9F0);
  static const _green = Color(0xFF0E7C56);

  @override
  State<InvoicesTable> createState() => _InvoicesTableState();
}

class _InvoicesTableState extends State<InvoicesTable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  String _fmt(double v) => v.toStringAsFixed(2);

  String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Color _restColor(double rest) =>
      rest > 0 ? ColorManger.red : InvoicesTable._green;

  Widget _badge(double rest) {
    final paid = rest <= 0;
    final color = paid ? InvoicesTable._green : ColorManger.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        paid ? 'Paid' : ' ${_fmt(rest)}',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOutCubic));
    _enterCtrl.forward();
  }

  @override
  void dispose() {
    _enterCtrl.dispose();
    super.dispose();
  }

  Widget _actions(InvoiceModel inv) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (inv.rest > 0)
        IconButton(
          tooltip: 'Pay',
          visualDensity: VisualDensity.compact,
          icon: const Icon(
            Icons.payments_outlined,
            color: InvoicesTable._green,
          ),
          onPressed: () => widget.onPay(inv),
        ),
      IconButton(
        tooltip: 'Payments',
        visualDensity: VisualDensity.compact,
        icon: Icon(Icons.history_rounded, color: ColorManger.primary),
        onPressed: () => widget.onHistory(inv),
      ),
      const SizedBox(width: 4),
      SvgIconBtn(
        asset: SvgManger.edit,
        color: ColorManger.primary,
        effect: IconHoverEffect.tilt,
        tooltip: 'Edit',
        onTap: () => widget.onEdit(inv),
      ),
      const SizedBox(width: 8),
      SvgIconBtn(
        asset: SvgManger.delete,
        color: ColorManger.red,
        effect: IconHoverEffect.shake,
        tooltip: 'Delete',
        onTap: () => widget.onDelete(inv),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SectionCard(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Text(
                    'Saved Invoices',
                    style: Style.bold12tableHeader.copyWith(fontSize: 15),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManger.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${widget.invoices.length}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: ColorManger.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.invoices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Center(
                  child: AppLottie(
                    asset: LottieManger.noItemInBox,
                    size: 120,
                    fallback: Text(
                      'No invoices found',
                      style: Style.semiBold14section.copyWith(
                        color: ColorManger.primary,
                        fontSize: 15,
                      ),
                    ),
                    repeat: false,
                  ),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, c) {
                  if (c.maxWidth < InvoicesTable._mobileBreakpoint) {
                    return _buildCards();
                  }
                  return _buildTable(c.maxWidth);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTable(double maxWidth) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: maxWidth),
        child: DataTable(
          headingRowColor: const WidgetStatePropertyAll(
            InvoicesTable._headerBg,
          ),
          headingTextStyle: Style.bold12tableHeader,
          dataTextStyle: Style.regular13tableCell,
          dividerThickness: 1,
          columns: const [
            DataColumn(label: Text('BILL NO.')),
            DataColumn(label: Text('DATE')),
            DataColumn(label: Text('CLIENT')),
            DataColumn(label: Text('TOTAL')),
            DataColumn(label: Text('DISCOUNT')),
            DataColumn(label: Text('NET')),
            DataColumn(label: Text('PAID')),
            DataColumn(label: Text('REST')),
            DataColumn(label: Text('STATUS')),
            DataColumn(label: Text('ACTIONS')),
          ],
          rows: [
            for (final inv in widget.invoices)
              DataRow(
                cells: [
                  DataCell(
                    Text(
                      '#${inv.billNumber ?? ''}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataCell(Text(_date(inv.billDate))),
                  DataCell(Text(inv.clientName ?? '')),
                  DataCell(Text(_fmt(inv.billsTotal))),
                  DataCell(Text(_fmt(inv.valueDiscount))),
                  DataCell(
                    Text(
                      _fmt(inv.net),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  DataCell(Text(_fmt(inv.paidUp))),
                  DataCell(
                    Text(
                      _fmt(inv.rest),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _restColor(inv.rest),
                      ),
                    ),
                  ),
                  DataCell(_badge(inv.rest)),
                  DataCell(_actions(inv)),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.invoices.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final inv = widget.invoices[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: InvoicesTable._lineColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Invoice #${inv.billNumber ?? ''}',
                          style: Style.bold12tableHeader.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${inv.clientName ?? ''} • ${_date(inv.billDate)}',
                          style: Style.regular13tableCell.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _actions(inv),
                ],
              ),
              const Divider(height: 20, color: InvoicesTable._lineColor),
              Row(
                children: [
                  _stat('Total', _fmt(inv.billsTotal)),
                  _stat('Discount', _fmt(inv.valueDiscount)),
                  _stat('Net', _fmt(inv.net)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _stat('Paid', _fmt(inv.paidUp)),
                  _stat('Rest', _fmt(inv.rest), color: _restColor(inv.rest)),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _badge(inv.rest),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(delay: (80 * i).ms).slideY(begin: 0.1);
      },
    );
  }

  Widget _stat(String label, String value, {Color? color}) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Style.bold12tableHeader.copyWith(
            fontSize: 10,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Style.regular13tableCell.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    ),
  );
}