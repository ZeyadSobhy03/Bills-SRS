import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../data/model/company_model.dart';
import 'icon_btn.dart';

class CompanyCardItem extends StatelessWidget { final int index;
final CompanyModel company;
final VoidCallback onEdit;
final VoidCallback onDelete;

const CompanyCardItem({
  super.key,
  required this.index,
  required this.company,
  required this.onEdit,
  required this.onDelete,
});
@override
Widget build(BuildContext context) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
    decoration: BoxDecoration(
      color: ColorManger.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: const [
        BoxShadow(
          color: ColorManger.cardShadow,
          blurRadius: 12,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ColorManger.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$index',
            style: Style.semiBold14section.copyWith(fontSize: 12),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                company.name,
                style: Style.semiBold14section.copyWith(
                  color: ColorManger.primary,
                ),
              ),

            ],
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconBtn(Icons.edit_outlined, ColorManger.primary, onEdit),
            iconBtn(Icons.delete_outline, Colors.red, onDelete),
          ],
        ),
      ],
    ),
  );
}

}