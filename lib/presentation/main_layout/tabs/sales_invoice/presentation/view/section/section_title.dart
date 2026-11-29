import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';


class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Style.semiBold16cardTitle),
          const SizedBox(height: 8),
          // dotted divider
          LayoutBuilder(
            builder: (_, c) {
              final count = (c.maxWidth / 4).floor();
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  count,
                  (_) => Container(
                    width: 2,
                    height: 1,
                    color: ColorManger.inputBorder,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
