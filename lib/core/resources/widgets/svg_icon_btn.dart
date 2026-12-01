import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

enum IconHoverEffect { tilt, shake }

class SvgIconBtn extends StatefulWidget {
  const SvgIconBtn({
    super.key,
    required this.asset,
    required this.color,
    required this.onTap,
    this.tooltip,
    this.effect = IconHoverEffect.tilt,
  });

  final String asset;
  final Color color;
  final VoidCallback onTap;
  final String? tooltip;
  final IconHoverEffect effect;

  @override
  State<SvgIconBtn> createState() => _SvgIconBtnState();
}

class _SvgIconBtnState extends State<SvgIconBtn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );

  // اهتزازة بتخف تدريجيًا (القيم بالدورات: 0.04 ≈ 14 درجة)
  late final Animation<double> _shake = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.0, end: -0.04), weight: 1),
    TweenSequenceItem(tween: Tween(begin: -0.04, end: 0.04), weight: 2),
    TweenSequenceItem(tween: Tween(begin: 0.04, end: -0.03), weight: 2),
    TweenSequenceItem(tween: Tween(begin: -0.03, end: 0.02), weight: 2),
    TweenSequenceItem(tween: Tween(begin: 0.02, end: 0.0), weight: 1),
  ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  bool _hovered = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHover(bool value) {
    setState(() => _hovered = value);
    if (value && widget.effect == IconHoverEffect.shake) {
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color;

    Widget icon = SvgPicture.asset(
      widget.asset,
      width: 18,
      height: 18,
      theme: SvgTheme(currentColor: color),
    );

    icon = switch (widget.effect) {
      IconHoverEffect.tilt => AnimatedRotation(
        turns: _hovered ? -0.06 : 0,
        alignment: Alignment.bottomLeft,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: icon,
      ),
      IconHoverEffect.shake => RotationTransition(
        turns: _shake,
        alignment: Alignment.bottomCenter,
        child: icon,
      ),
    };

    final button = MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: AnimatedScale(
        scale: _hovered ? 1.1 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: Material(
          color: color.withValues(alpha: _hovered ? 0.16 : 0.08),
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            splashColor: color.withValues(alpha: 0.2),
            onTap: widget.onTap,
            child: Padding(padding: const EdgeInsets.all(7), child: icon),
          ),
        ),
      ),
    );

    return widget.tooltip == null
        ? button
        : Tooltip(message: widget.tooltip!, child: button);
  }
}
