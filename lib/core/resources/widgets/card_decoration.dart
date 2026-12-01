import 'package:cupertino_ui/cupertino_ui.dart';

import '../color/color_manger.dart';

BoxDecoration cardDecoration() => BoxDecoration(
  color: ColorManger.white,
  borderRadius: BorderRadius.circular(14),
  border: Border(
    left: BorderSide(color: ColorManger.primary, width: 4),
  ),
  boxShadow: const [
    BoxShadow(
      color: ColorManger.cardShadow,
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ],
);