import 'package:material_ui/material_ui.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({super.key, required this.children, required this.labelWidth});
  final List<Widget> children;
  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => Padding(
        padding: EdgeInsets.only(left: c.maxWidth < 480 ? 0 : labelWidth),
        child: Row(children: children),
      ),
    );
  }
}
