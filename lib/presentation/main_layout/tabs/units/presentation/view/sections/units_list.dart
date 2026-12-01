import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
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
      ).animate().fadeIn(delay: (80 * index).ms).slideY(begin: 0.1),
    );
  }

}
class UnitCard extends StatefulWidget {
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
  State<UnitCard> createState() => _UnitCardState();
}

class _UnitCardState extends State<UnitCard> {
  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: ColorManger.primary.withValues(alpha: 0.1),
            child: Icon(Icons.business, color: ColorManger.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.unit.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SvgIconBtn(
            asset: SvgManger.edit,
            color: ColorManger.primary,
            effect: IconHoverEffect.tilt,
            tooltip: 'Edit',
            onTap: widget.onEdit,
          ),
          const SizedBox(width: 8),
          SvgIconBtn(
            asset: SvgManger.delete,
            color: ColorManger.red,
            effect: IconHoverEffect.shake,
            tooltip: 'Delete',
            onTap: widget.onDelete,
          ),

        ],
      ),
    );
  }
}
