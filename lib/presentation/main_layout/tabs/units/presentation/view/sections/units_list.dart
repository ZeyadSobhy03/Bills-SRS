import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';
import '../../../data/model/units_model.dart';

class UnitsList extends StatelessWidget {
  const UnitsList({super.key, required this.units, required this.onEdit, required this.onDelete});
  final List<UnitsModel> units;
  final ValueChanged<UnitsModel> onEdit;
  final ValueChanged<UnitsModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: units.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => UnitCard(
        unit: units[index],
        index: index + 1,
        onEdit: () => onEdit(units[index]),
        onDelete: () => onDelete(units[index]),
      ),
    );
  }

}
class UnitCard extends StatelessWidget {
  const UnitCard({
    super.key,
    required this.unit,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  final UnitsModel unit;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: ColorManger.primary.withValues(alpha: 0.1),
                child: Text(
                  '$index',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ColorManger.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  unit.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Edit',
                visualDensity: VisualDensity.compact,
                onPressed: onEdit,
                icon: const Icon(
                  Icons.edit_outlined,
                  color: ColorManger.primary,
                ),
              ),
              IconButton(
                tooltip: 'Delete',
                visualDensity: VisualDensity.compact,
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  color: ColorManger.red,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
