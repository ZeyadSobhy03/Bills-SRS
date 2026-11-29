import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_title.dart';

import 'action_button.dart';
import 'buttons_row.dart';

class RightCard extends StatelessWidget {
  const RightCard({
    super.key,
    required this.billsTotalController,
    required this.percentDiscountController,
    required this.valueDiscountController,
    required this.netController,
    required this.paidController,
    required this.restController,
    this.decimal,
    required this.labelWidth,
    this.onSave,
    this.onCancel,
  });

  final TextEditingController billsTotalController;
  final TextEditingController percentDiscountController;
  final TextEditingController valueDiscountController;
  final TextEditingController netController;
  final TextEditingController paidController;
  final TextEditingController restController;
  final List<TextInputFormatter>? decimal;
  final double labelWidth;
  final VoidCallback? onSave;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      children: [
        const SectionTitle(title: 'Other Details'),
        CustomTextFormedFiled(
          label: 'Bills Total',
          controller: billsTotalController,
          hint: '0.00',
          readOnly: true,
        ),
        CustomTextFormedFiled(
          label: 'Percentage Discount',
          controller: percentDiscountController,
          hint: '0',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: decimal,
        ),
        CustomTextFormedFiled(
          label: 'Value Discount',
          controller: valueDiscountController,
          hint: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: decimal,
        ),
        CustomTextFormedFiled(
          label: 'The Net',
          controller: netController,
          hint: '0.00',
          readOnly: true,
        ),
        CustomTextFormedFiled(
          label: 'Paid Up',
          controller: paidController,
          hint: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: decimal,
        ),
        CustomTextFormedFiled(
          label: 'The Rest',
          controller: restController,
          hint: '0.00',
          readOnly: true,
        ),
        const SizedBox(height: 8),
        ButtonsRow(
          labelWidth: labelWidth,
          children: [
            ActionsButton(
              label: 'Cancel',
              color: const Color(0xFFC8294A),
              hPad: 28,
              onPressed: () => onCancel?.call(),
            ),
            const SizedBox(width: 12),
            ActionsButton(
              label: 'Save',
              color: const Color(0xFF0E7C56),
              hPad: 36,
              onPressed: () => onSave?.call(),
            ),
          ],
        ),
      ],
    );
  }
}