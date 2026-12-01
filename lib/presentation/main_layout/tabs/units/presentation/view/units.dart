import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/widgets/show_feed_back.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view/sections/units_card.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view/sections/units_table.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view_model/units_view_model.dart';

class Units extends StatefulWidget {
  const Units({super.key});

  @override
  State<Units> createState() => _UnitsState();
}

class _UnitsState extends State<Units> {
  UnitsModel? _editingUnit;

  @override
  void initState() {
    super.initState();
    context.read<UnitsCubit>().getAllUnits();
  }

  void _onEdit(UnitsModel unit) => setState(() => _editingUnit = unit);

  void _onEditDone() => setState(() => _editingUnit = null);

  Future<void> _onDelete(UnitsModel unit) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ColorManger.white,
        title: const Text('Delete Unit'),
        content: Text('Are you sure you want to delete "${unit.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    if (_editingUnit?.id == unit.id) _onEditDone();
    showFeedback(
      asset: LottieManger.successCheck,
      fallbackIcon: Icons.delete_outline,
      text: 'Unit "${unit.name}" deleted successfully',
      color: ColorManger.red,
      context: context,
    );
    context.read<UnitsCubit>().removeUnit(unit.id!);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final small = constraints.maxWidth < 700;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: small ? 16 : 48,
            vertical: small ? 16 : 36,
          ),
          child: Column(
            children: [
              UnitsCard(editingUnit: _editingUnit, onEditDone: _onEditDone),
              const SizedBox(height: 16),
              BlocBuilder<UnitsCubit, UnitsState>(
                buildWhen: (_, current) => current is UnitsLoaded,
                builder: (context, state) {
                  final units = state is UnitsLoaded
                      ? state.units
                      : <UnitsModel>[];
                  return UnitsTable(
                    units: units,
                    onEdit: _onEdit,
                    onDelete: _onDelete,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
