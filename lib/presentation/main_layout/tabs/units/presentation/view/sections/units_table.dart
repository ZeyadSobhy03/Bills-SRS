import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view/sections/units_list.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';

class UnitsTable extends StatelessWidget {
  const UnitsTable({
    super.key,
    required this.units,
    required this.onEdit,
    required this.onDelete,
  });

  final List<UnitsModel> units;
  final ValueChanged<UnitsModel> onEdit;
  final ValueChanged<UnitsModel> onDelete;

  static const double _mobileBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    if (units.isEmpty) return const _EmptyState();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < _mobileBreakpoint;

        return isCompact
            ? UnitsList(units: units, onEdit: onEdit, onDelete: onDelete)
            : _UnitsDataTable(
                units: units,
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
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.straighten, size: 48, color: ColorManger.textSecondary),
          SizedBox(height: 12),
          Text(
            'No units yet',
            style: TextStyle(fontSize: 14, color: ColorManger.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _UnitsDataTable extends StatelessWidget {
  const _UnitsDataTable({
    required this.units,
    required this.onEdit,
    required this.onDelete,
    required this.minWidth,
  });

  final List<UnitsModel> units;
  final ValueChanged<UnitsModel> onEdit;
  final ValueChanged<UnitsModel> onDelete;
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
              DataColumn(label: Text('UNIT NAME')),
              DataColumn(label: Text('ACTIONS')),
            ],
            rows: [
              for (var i = 0; i < units.length; i++)
                DataRow(
                  cells: [
                    DataCell(Text('${i + 1}')),
                    DataCell(Text(units[i].name)),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Edit',
                            icon: const Icon(
                              Icons.edit,
                              color: ColorManger.primary,
                            ),
                            onPressed: () => onEdit(units[i]),
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            icon: const Icon(
                              Icons.delete,
                              color: ColorManger.red,
                            ),
                            onPressed: () => onDelete(units[i]),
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
