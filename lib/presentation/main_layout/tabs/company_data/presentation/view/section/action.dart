import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';


class ActionButton extends StatelessWidget {
  final bool isSaving;
  final VoidCallback onCancel;
  final VoidCallback onSave;
  const ActionButton({
    super.key,
    required this.isSaving,
    required this.onCancel,
    required this.onSave,
  });
  ButtonStyle _style(Color color) => ElevatedButton.styleFrom(
    backgroundColor: color,
    foregroundColor: ColorManger.white,
    elevation: 0,
    minimumSize: const Size(0, 44),
    padding: const EdgeInsets.symmetric(horizontal: 22),
    textStyle: Style.semiBold14button,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final left = c.maxWidth < 480 ? 0.0 : 156.0;
        return Padding(
          padding: EdgeInsets.only(left: left),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                style: _style(ColorManger.red),
                onPressed: isSaving ? null : onCancel,
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: _style(ColorManger.green),
                onPressed: isSaving ? null : onSave,
                child: isSaving
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: ColorManger.white,
                  ),
                )
                    : const Text('Save'),
              ),
            ],
          ),
        );
      },
    );
  }
}
