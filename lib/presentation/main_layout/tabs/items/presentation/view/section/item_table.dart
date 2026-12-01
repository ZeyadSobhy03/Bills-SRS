import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/section/items_list.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';

class ItemTable extends StatelessWidget {
  const ItemTable({
    super.key,
    required this.items,
    required this.onEdit,
    required this.onDelete,
  });

  final List<ItemsModel> items;
  final ValueChanged<ItemsModel> onEdit;
  final ValueChanged<ItemsModel> onDelete;

  static const double _mobileBreakpoint = 900;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < _mobileBreakpoint;

        if (items.isEmpty) {
          return Center(
            child:  AppLottie(asset: LottieManger.noItemInBox,
            size: 200,
              repeat: true,
              fallback: Center(
                child: Text(
                  'No items available',
                  style: Style.regular14header.copyWith(color: ColorManger.primary),
                ),
              ),
            ),
          );
        }

        return isCompact
            ? ItemsList(items: items, onEdit: onEdit, onDelete: onDelete)
            : _ItemsDataTable(
          items: items,
          onEdit: onEdit,
          onDelete: onDelete,
          minWidth: constraints.maxWidth,
        );
      },
    );
  }
}




class _ItemsDataTable extends StatefulWidget {
  const _ItemsDataTable({
    required this.items,
    required this.onEdit,
    required this.onDelete,
    required this.minWidth,
  });

  final List<ItemsModel> items;
  final ValueChanged<ItemsModel> onEdit;
  final ValueChanged<ItemsModel> onDelete;
  final double minWidth;

  @override
  State<_ItemsDataTable> createState() => _ItemsDataTableState();
}

class _ItemsDataTableState extends State<_ItemsDataTable> with SingleTickerProviderStateMixin {

  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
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
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: cardDecoration(),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: widget.minWidth - 32),
              child: DataTable(
                headingTextStyle: Style.bold12tableHeader,
                dataTextStyle: Style.regular13tableCell,
                dividerThickness: 1,
                columns: const [
                  DataColumn(label: Text('#')),
                  DataColumn(label: Text('Item Code')),
                  DataColumn(label: Text('Company')),
                  DataColumn(label: Text('Type')),
                  DataColumn(label: Text('Unit')),
                  DataColumn(label: Text('Item Name')),
                  DataColumn(label: Text('Selling Price')),
                  DataColumn(label: Text('Buying Price')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (var i = 0; i < widget.items.length; i++)
                    DataRow(
                      cells: [
                        DataCell(Text('${i + 1}')),
                        DataCell(Text('${widget.items[i].itemCode ?? '-'}')),
                        DataCell(Text(widget.items[i].companyName ?? '-')),
                        DataCell(Text(widget.items[i].typeName ?? '-')),
                        DataCell(Text(widget.items[i].unitName ?? '-')),
                        DataCell(Text(widget.items[i].name)),
                        DataCell(Text(widget.items[i].sellingPrice.toStringAsFixed(2))),
                        DataCell(Text(widget.items[i].buyingPrice.toStringAsFixed(2))),
                        DataCell(
                          Row(
                            children: [
                              SvgIconBtn(
                                asset: SvgManger.edit,
                                color: ColorManger.primary,
                                effect: IconHoverEffect.tilt,
                                tooltip: 'Edit',
                                onTap: () => widget.onEdit(widget.items[i]),
                              ),
                              const SizedBox(height: 8),
                              SvgIconBtn(
                                asset: SvgManger.delete,
                                color: ColorManger.red,
                                effect: IconHoverEffect.shake,
                                tooltip: 'Delete',
                                onTap: () => widget.onDelete(widget.items[i]),
                              )
                            ],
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
}





