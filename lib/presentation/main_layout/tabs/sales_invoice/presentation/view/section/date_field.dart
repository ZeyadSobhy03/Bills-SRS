import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';


class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.text,
    required this.onTap,
    this.validator,
    required this.labelWidth,
  });

  final String label;
  final String text;
  final VoidCallback onTap;
  final String? Function(String?)? validator;
  final double labelWidth;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final field = FormField<String>(
      validator: (_) => validator?.call(text),
      builder: (state) => InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: InputDecorator(
          isEmpty: false,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: ColorManger.white,
            constraints: const BoxConstraints(minHeight: 44),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            errorText: state.errorText,
            errorStyle: const TextStyle(color: ColorManger.red, fontSize: 12),
            border: _border(ColorManger.inputBorder),
            enabledBorder: _border(ColorManger.inputBorder),
            errorBorder: _border(ColorManger.red),
            suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
          ),
          child: Text(
            text.isEmpty ? 'mm/dd/yyyy' : text,
            style: text.isEmpty
                ? Style.regular14disabledInput
                : Style.regular14input,
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < 480) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label.toUpperCase(), style: Style.semiBold12fieldLabel),
                const SizedBox(height: 8),
                field,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: labelWidth,
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Text(
                    label.toUpperCase(),
                    textAlign: TextAlign.right,
                    style: Style.semiBold12fieldLabel,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: field),
            ],
          );
        },
      ),
    );
  }
}
