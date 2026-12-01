import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class AppLottie extends StatelessWidget {
  final String asset;
  final double size;
  final bool repeat;
  final Widget fallback;

  const AppLottie({
    super.key,
    required this.asset,
    this.size = 150,
    this.repeat = true,
    this.fallback = const SizedBox.shrink(),
  });

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      asset,
      width: size,
      height: size,
      repeat: repeat,
      errorBuilder: (_, _, _) =>
          SizedBox(width: size, height: size, child: fallback),
    );
  }
}
