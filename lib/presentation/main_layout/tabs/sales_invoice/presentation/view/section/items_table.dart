import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_card.dart';

import '../../../data/model/item_model.dart';

class ItemsTable extends StatelessWidget {
  const ItemsTable({
    super.key,
    required this.lines,
    this.onRemove,
    this.onEdit,
  });

  final List<InvoiceLine> lines;
  final ValueChanged<int>? onRemove;
  final ValueChanged<int>? onEdit;

  static const _headers = [
    'Item Code',
    'Item Name',
    'Unit',
    'Quantity',
    'Selling Price',
    'Discount',
    'Total',
    'Balance',
    '',
  ];

  static const _flex = [1.0, 1.6, 1.0, 1.0, 1.3, 1.1, 1.1, 1.1, 1.3];
  static const _minWidth = 900.0;
  static const _mobileBreakpoint = 600.0;

  static const _headerBg = ColorManger.white;
  static const _stripeBg = Color(0xFFFAFBFD);
  static const _lineColor = Color(0xFFE6E9F0);

  String _fmt(double v) => v.toStringAsFixed(2);

  Widget _cell(String text, TextStyle style, {Alignment? align}) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Align(
      alignment: align ?? Alignment.centerLeft,
      child: Text(text, style: style),
    ),
  );

  Widget _actions(int i) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _iconBtn(Icons.edit_outlined, ColorManger.primary, 'Edit',
          onEdit == null ? null : () => onEdit!(i)),
      const SizedBox(width: 4),
      _iconBtn(Icons.delete_outline, ColorManger.red, 'Remove',
          onRemove == null ? null : () => onRemove!(i)),
    ],
  );

  Widget _iconBtn(
      IconData icon, Color color, String tip, VoidCallback? onTap) {
    return Tooltip(
      message: tip,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text('Invoice Items',
                  style: Style.bold12tableHeader.copyWith(fontSize: 15)),
              const SizedBox(width: 8),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: ColorManger.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${lines.length}',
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
        if (lines.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 36, color: Colors.grey.shade400),
                  const SizedBox(height: 8),
                  Text('No items added yet',
                      style: Style.regular13emptyState),
                ],
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < _mobileBreakpoint) return _buildCards();
              return _buildTable(c.maxWidth);
            },
          ),
      ],
    );
  }

  Widget _buildTable(double maxWidth) {
    final width = maxWidth < _minWidth ? _minWidth : maxWidth;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: width,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: {
              for (int i = 0; i < _flex.length; i++)
                i: FlexColumnWidth(_flex[i]),
            },
            border: const TableBorder(
              horizontalInside: BorderSide(color: _lineColor),
              bottom: BorderSide(color: _lineColor),
            ),
            children: [
              TableRow(
                decoration: const BoxDecoration(color: _headerBg),
                children: _headers
                    .map((h) =>
                    _cell(h.toUpperCase(), Style.bold12tableHeader))
                    .toList(),
              ),
              for (int i = 0; i < lines.length; i++)
                TableRow(
                  decoration: BoxDecoration(
                    color: i.isOdd ? _stripeBg : Colors.white,
                  ),
                  children: [
                    _cell(lines[i].code, Style.regular13tableCell),
                    _cell(
                      lines[i].name,
                      Style.regular13tableCell
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    _cell(lines[i].unit, Style.regular13tableCell),
                    _cell('${lines[i].quantity}', Style.regular13tableCell),
                    _cell(_fmt(lines[i].price), Style.regular13tableCell),
                    _cell(
                      _fmt(lines[i].discount),
                      Style.regular13tableCell.copyWith(
                        color: lines[i].discount > 0
                            ? ColorManger.red
                            : null,
                      ),
                    ),
                    _cell(_fmt(lines[i].total), Style.regular13tableCell),
                    _cell(
                      _fmt(lines[i].balance),
                      Style.regular13tableCell.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorManger.primary,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _actions(i),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: lines.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final l = lines[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _lineColor),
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
                          l.name,
                          style: Style.bold12tableHeader
                              .copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text('Code ${l.code} • ${l.unit}',
                            style: Style.regular13tableCell
                                .copyWith(color: Colors.grey)),
                      ],
                    ),
                  ),
                  _actions(i),
                ],
              ),
              const Divider(height: 20, color: _lineColor),
              Row(
                children: [
                  _stat('Qty', '${l.quantity}'),
                  _stat('Price', _fmt(l.price)),
                  _stat('Discount', _fmt(l.discount),
                      color: l.discount > 0 ? ColorManger.red : null),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: ColorManger.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
         //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total ${_fmt(l.total)}',
                        style: Style.regular13tableCell),
                    Text(
                      'Balance ${_fmt(l.balance)}',
                      style: Style.bold12tableHeader.copyWith(
                        fontSize: 14,
                        color: ColorManger.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String label, String value, {Color? color}) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: Style.bold12tableHeader.copyWith(
                fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(value,
            style: Style.regular13tableCell
                .copyWith(fontWeight: FontWeight.w600, color: color)),
      ],
    ),
  );
}