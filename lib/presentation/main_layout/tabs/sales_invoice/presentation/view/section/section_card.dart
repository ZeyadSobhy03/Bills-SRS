import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';


class SectionCard extends StatelessWidget {
  final List<Widget> children;
  const SectionCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      decoration: BoxDecoration(
        color: ColorManger.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(
            color: ColorManger.primary,
            width: 4,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: ColorManger.cardShadow,
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
