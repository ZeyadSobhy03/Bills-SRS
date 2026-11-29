import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../data/model/types_model.dart';
import '../../view_model/types_view_model.dart';

BoxDecoration get _cardDeco => BoxDecoration(
  color: ColorManger.white,
  borderRadius: BorderRadius.circular(14),
  boxShadow: const [
    BoxShadow(
      color: ColorManger.cardShadow,
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ],
);

class TypesList extends StatelessWidget {
  const TypesList({super.key, required this.onEdit});

  final ValueChanged<TypesModel> onEdit;

  Future<void> _delete(BuildContext context, TypesModel t) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ColorManger.white,

        title: const Text('Delete type'),
        content: Text('Delete "${t.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: ColorManger.red),
            ),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<TypesCubit>().removeType(t.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TypesCubit, TypesState>(
      builder: (context, state) {
        if (state.loading && state.types.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator(
              color: ColorManger.primary,
            )),
          );
        }
        if (state.types.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: _cardDeco,
            child: const Text(
              'No types yet.',
              style: Style.regular13emptyState,
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, c) => c.maxWidth >= 700
              ? _TypesTable(
                  types: state.types,
                  onEdit: onEdit,
                  onDelete: (t) => _delete(context, t),
                )
              : _TypesMobileList(
                  types: state.types,
                  onEdit: onEdit,
                  onDelete: (t) => _delete(context, t),
                ),
        );
      },
    );
  }
}

class _RowActions extends StatelessWidget {
  const _RowActions({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Edit',
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined, color: ColorManger.primary),
        ),
        IconButton(
          tooltip: 'Delete',
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline, color: ColorManger.red),
        ),
      ],
    );
  }
}

// ───── Desktop ─────
class _TypesTable extends StatelessWidget {
  const _TypesTable({
    required this.types,
    required this.onEdit,
    required this.onDelete,
  });

  final List<TypesModel> types;
  final ValueChanged<TypesModel> onEdit;
  final ValueChanged<TypesModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco,
      child: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: c.maxWidth),
            child: DataTable(
              headingTextStyle: Style.bold12tableHeader,
              dataTextStyle: Style.regular13tableCell,
              dividerThickness: 1,
              columns: const [
                DataColumn(label: Text('COMPANY')),
                DataColumn(label: Text('TYPE NAME')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                for (final t in types)
                  DataRow(
                    cells: [
                      DataCell(Text(t.companyName ?? '-')),
                      DataCell(Text(t.name)),
                      DataCell(
                        _RowActions(
                          onEdit: () => onEdit(t),
                          onDelete: () => onDelete(t),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───── Mobile ─────
class _TypesMobileList extends StatelessWidget {
  const _TypesMobileList({
    required this.types,
    required this.onEdit,
    required this.onDelete,
  });

  final List<TypesModel> types;
  final ValueChanged<TypesModel> onEdit;
  final ValueChanged<TypesModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: types.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final t = types[i];
        return Container(
          decoration: _cardDeco,
          child: ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            title: Text(t.name, style: Style.semiBold14section),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                [
                  t.companyName ?? '-',
                  if (t.notes != null) t.notes!,
                ].join('\n'),
                style: Style.regular13cardDesc,
              ),
            ),
            trailing: _RowActions(
              onEdit: () => onEdit(t),
              onDelete: () => onDelete(t),
            ),
          ),
        );
      },
    );
  }
}
