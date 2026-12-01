import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/svg_manger.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/company_model.dart';

class CompanyCardItem extends StatefulWidget {
  final int index;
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
  State<CompanyCardItem> createState() => _CompanyCardItemState();
}

class _CompanyCardItemState extends State<CompanyCardItem> {

  @override
  Widget build(BuildContext context) {
    final name = widget.company.name.trim();
    final initial = name.isEmpty ? '?' : name[0].toUpperCase();


    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      width: double.infinity,
      transform: Matrix4.translationValues(0, -3 , 0),
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      decoration: BoxDecoration(
        color: ColorManger.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(
            color: ColorManger.primary,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: ColorManger.cardShadow,
            blurRadius:  20 ,
            offset: Offset(0,  6 ),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ColorManger.primary, ColorManger.darkPrimary],
              ),
            ),
            child: Text(
              initial,
              style: TextStyle(
                color: ColorManger.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Style.semiBold14section.copyWith(
                    color: ColorManger.primary,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManger.lightPrimary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '#${widget.index}',
                    style: TextStyle(
                      color: ColorManger.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgIconBtn(
                asset: SvgManger.edit,
                color: ColorManger.primary,
                effect: IconHoverEffect.tilt,
                tooltip: 'Edit',
                onTap: widget.onEdit,
              ),
              const SizedBox(height: 8),
              SvgIconBtn(
                asset: SvgManger.delete,
                color: ColorManger.red,
                effect: IconHoverEffect.shake,
                tooltip: 'Delete',
                onTap: widget.onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}