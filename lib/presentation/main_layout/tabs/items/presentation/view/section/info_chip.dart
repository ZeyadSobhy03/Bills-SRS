import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.icon, this.text});

  final IconData icon;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final label = (text == null || text!.isEmpty) ? '-' : text!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: ColorManger.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: ColorManger.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: ColorManger.primary,
            ),
          ),
        ],
      ),
    );
  }
}
