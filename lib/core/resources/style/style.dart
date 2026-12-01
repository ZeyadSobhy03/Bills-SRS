import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';

class Style {
  static const String _font = 'Inter';

  // ───── Sidebar ─────
  static const TextStyle logo17 = TextStyle(
    fontFamily: _font,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: ColorManger.primary,
  );

  static const TextStyle reular14sidebarText = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: ColorManger.sidebarText,
  );

  static const TextStyle semiBold14sidebarActive = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorManger.primary,
  );

  // ───── Header ─────
  static const TextStyle regular14header = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: ColorManger.white,
  );

  // ───── Titles ─────
  static const TextStyle bold22title = TextStyle(
    fontFamily: _font,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: ColorManger.textPrimary,
  );

  static const TextStyle regular13subtitle = TextStyle(
    fontFamily: _font,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: ColorManger.textSecondary,
  );

  static const TextStyle semiBold14section = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorManger.primary,
  );

  // ───── Forms ─────
  static const TextStyle semiBold12fieldLabel = TextStyle(
    fontFamily: _font,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.96, // 0.08em
    color: ColorManger.label,
  );

  static const TextStyle regular14input = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: ColorManger.textPrimary,
  );

  static const TextStyle regular14disabledInput = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: ColorManger.label,
  );

  static const TextStyle semiBold14button = TextStyle(
    fontFamily: _font,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorManger.white,
  );

  // ───── Tables ─────
  static const TextStyle bold12tableHeader = TextStyle(
    fontFamily: _font,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.72, // 0.06em
    color: ColorManger.primary,
  );

  static const TextStyle regular13tableCell = TextStyle(
    fontFamily: _font,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: ColorManger.textPrimary,
  );

  static const TextStyle regular13emptyState = TextStyle(
    fontFamily: _font,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: ColorManger.label,
  );

  // ───── Home cards ─────
  static const TextStyle semiBold16cardTitle = TextStyle(
    fontFamily: _font,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: ColorManger.primary,
  );

  static const TextStyle regular13cardDesc = TextStyle(
    fontFamily: _font,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: ColorManger.label,
  );
}