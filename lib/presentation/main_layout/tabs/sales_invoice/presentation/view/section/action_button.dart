import 'package:material_ui/material_ui.dart';

class ActionsButton extends StatelessWidget {
  const ActionsButton({super.key, required this.label, required this.color, required this.onPressed, required this.hPad});
  final String label;
  final Color color;
  final VoidCallback onPressed;
  final double hPad;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
