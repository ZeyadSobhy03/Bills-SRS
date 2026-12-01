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

class ItemsTable extends StatefulWidget {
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

  @override
  State<ItemsTable> createState() => _ItemsTableState();
}

class _ItemsTableState extends State<ItemsTable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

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
      SvgIconBtn(
        asset: SvgManger.edit,
        color: ColorManger.primary,
        effect: IconHoverEffect.tilt,
        tooltip: 'Edit',
        onTap: () => widget.onEdit?.call(i),
      ),
      const SizedBox(height: 8),
      SvgIconBtn(
        asset: SvgManger.delete,
        color: ColorManger.red,
        effect: IconHoverEffect.shake,
        tooltip: 'Delete',
        onTap: () => widget.onRemove?.call(i),
      ),
    ],
  );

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

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text(
                'Invoice Items',
                style: Style.bold12tableHeader.copyWith(fontSize: 15),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: ColorManger.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${widget.lines.length}',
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
        if (widget.lines.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: AppLottie(
                asset: LottieManger.noItemInBox,
                size: 120,
                repeat: false,
                fallback: Text(
                  'No items added yet',
                  style: Style.semiBold14section.copyWith(
                    color: ColorManger.primary,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < ItemsTable._mobileBreakpoint) {
                return _buildCards();
              }
              return _buildTable(c.maxWidth);
            },
          ),
      ],
    );
  }

  Widget _buildTable(double maxWidth) {
    final width = maxWidth < ItemsTable._minWidth
        ? ItemsTable._minWidth
        : maxWidth;

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: width,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: {
                  for (int i = 0; i < ItemsTable._flex.length; i++)
                    i: FlexColumnWidth(ItemsTable._flex[i]),
                },
                border: const TableBorder(
                  horizontalInside: BorderSide(color: ItemsTable._lineColor),
                  bottom: BorderSide(color: ItemsTable._lineColor),
                ),
                children: [
                  TableRow(
                    decoration: const BoxDecoration(
                      color: ItemsTable._headerBg,
                    ),
                    children: ItemsTable._headers
                        .map(
                          (h) =>
                              _cell(h.toUpperCase(), Style.bold12tableHeader),
                        )
                        .toList(),
                  ),
                  for (int i = 0; i < widget.lines.length; i++)
                    TableRow(
                      decoration: BoxDecoration(
                        color: i.isOdd ? ItemsTable._stripeBg : Colors.white,
                      ),
                      children: [
                        _cell(widget.lines[i].code, Style.regular13tableCell),
                        _cell(
                          widget.lines[i].name,
                          Style.regular13tableCell.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        _cell(widget.lines[i].unit, Style.regular13tableCell),
                        _cell(
                          '${widget.lines[i].quantity}',
                          Style.regular13tableCell,
                        ),
                        _cell(
                          _fmt(widget.lines[i].price),
                          Style.regular13tableCell,
                        ),
                        _cell(
                          _fmt(widget.lines[i].discount),
                          Style.regular13tableCell.copyWith(
                            color: widget.lines[i].discount > 0
                                ? ColorManger.red
                                : null,
                          ),
                        ),
                        _cell(
                          _fmt(widget.lines[i].total),
                          Style.regular13tableCell,
                        ),
                        _cell(
                          _fmt(widget.lines[i].balance),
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
        ),
      ),
    );
  }

  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.lines.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final l = widget.lines[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ItemsTable._lineColor),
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
                          style: Style.bold12tableHeader.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Code ${l.code} • ${l.unit}',
                          style: Style.regular13tableCell.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _actions(i),
                ],
              ),
              const Divider(height: 20, color: ItemsTable._lineColor),
              Row(
                children: [
                  _stat('Qty', '${l.quantity}'),
                  _stat('Price', _fmt(l.price)),
                  _stat(
                    'Discount',
                    _fmt(l.discount),
                    color: l.discount > 0 ? ColorManger.red : null,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: ColorManger.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total ${_fmt(l.total)}',
                      style: Style.regular13tableCell,
                    ),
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
