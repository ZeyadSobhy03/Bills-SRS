import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';

class CustomTextFormedFiled extends StatelessWidget {
  const CustomTextFormedFiled({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.enabled = true,
    this.maxLines = 1,
    this.onChanged,
    this.readOnly = false,
    this.labelWidth = 140,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final double labelWidth;
  final bool? readOnly ;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: controller,
      enabled: enabled,
      maxLines: maxLines,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      readOnly: readOnly ?? false,
      style: enabled ? Style.regular14input : Style.regular14disabledInput,
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        filled: true,
        fillColor: enabled ? ColorManger.white : ColorManger.disabledField,
        constraints: const BoxConstraints(minHeight: 44),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        errorStyle: const TextStyle(color: ColorManger.red, fontSize: 12),
        border: _border(ColorManger.inputBorder),
        enabledBorder: _border(ColorManger.inputBorder),
        disabledBorder: _border(ColorManger.inputBorder),
        focusedBorder: _border(ColorManger.primary),
        errorBorder: _border(ColorManger.red),
        focusedErrorBorder: _border(ColorManger.red),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 480;

          if (narrow) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Style.semiBold12fieldLabel),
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
                    label,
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
