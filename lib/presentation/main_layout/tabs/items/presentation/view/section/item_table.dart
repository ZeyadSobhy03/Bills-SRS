import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/section/items_list.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';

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

        if (items.isEmpty) return const _EmptyState();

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

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: cardDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined,
              size: 48, color: ColorManger.textSecondary),
          const SizedBox(height: 12),
          Text(
            'No items yet',
            style: TextStyle(fontSize: 14, color: ColorManger.textSecondary),
          ),
        ],
      ),
    );
  }
}


class _ItemsDataTable extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minWidth - 32),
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
              for (var i = 0; i < items.length; i++)
                DataRow(
                  cells: [
                    DataCell(Text('${i + 1}')),
                    DataCell(Text('${items[i].itemCode ?? '-'}')),
                    DataCell(Text(items[i].companyName ?? '-')),
                    DataCell(Text(items[i].typeName ?? '-')),
                    DataCell(Text(items[i].unitName ?? '-')),
                    DataCell(Text(items[i].name)),
                    DataCell(Text(items[i].sellingPrice.toStringAsFixed(2))),
                    DataCell(Text(items[i].buyingPrice.toStringAsFixed(2))),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Edit',
                            onPressed: () => onEdit(items[i]),
                            icon: Icon(Icons.edit, color: ColorManger.primary),
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            onPressed: () => onDelete(items[i]),
                            icon: Icon(Icons.delete, color: ColorManger.red),
                          ),
                        ],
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
}





