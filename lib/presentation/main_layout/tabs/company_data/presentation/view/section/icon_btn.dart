import 'package:material_ui/material_ui.dart';

Widget iconBtn(IconData icon, Color color, VoidCallback onTap) {
  return IconButton(
    onPressed: onTap,
    icon: Icon(icon, size: 18),
    color: color,
    splashRadius: 18,
    constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
    padding: EdgeInsets.zero,
  );
}