import 'package:material_ui/material_ui.dart';

import '../color/color_manger.dart';
import 'app_lottie.dart';

Future<void> showFeedback({
  required String asset,
  required IconData fallbackIcon,
  required String text,
  required Color color,
  required BuildContext context,
}) async {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black26,
    builder: (ctx) {
      Future.delayed(const Duration(milliseconds: 1600), () {
        if (ctx.mounted && Navigator.of(ctx).canPop()) {
          Navigator.of(ctx).pop();
        }
      });
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        backgroundColor: ColorManger.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppLottie(
                asset: asset,
                size: 110,
                repeat: false,
                fallback: Icon(fallbackIcon, size: 64, color: color),
              ),
              const SizedBox(height: 8),
              Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}