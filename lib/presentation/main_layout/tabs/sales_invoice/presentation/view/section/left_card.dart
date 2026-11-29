import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_title.dart';

import '../../../../../../../core/resources/widgets/custom_drop_down.dart';
import '../../../../../../../core/resources/widgets/custom_text_formed_filed.dart';
import '../../../data/model/item_model.dart';
import 'action_button.dart';
import 'buttons_row.dart';
import 'date_field.dart';

class LeftCard extends StatelessWidget {
  const LeftCard({
    super.key,
    required this.labelWidth,
    required this.decimal,
    required this.billDate,
    required this.dateText,
    required this.onPickDate,
    required this.billNumberController,
    required this.clients,
    required this.selectedClient,
    required this.onClientChanged,
    required this.items,
    required this.selectedItem,
    required this.onItemChanged,
    required this.sellPriceController,
    required this.quantityController,
    required this.lineTotalController,
    required this.onAdd,
    required this.itemDiscountController,
  });

  final double labelWidth;
  final List<TextInputFormatter> decimal;

  // Bill details
  final DateTime? billDate;
  final String dateText;
  final VoidCallback onPickDate;
  final TextEditingController billNumberController;
  final List<ClientsModel> clients;
  final ClientsModel? selectedClient;
  final ValueChanged<ClientsModel?> onClientChanged;

  // Item details
  final List<InvoiceItem> items;
  final InvoiceItem? selectedItem;
  final ValueChanged<InvoiceItem?> onItemChanged;
  final TextEditingController sellPriceController;
  final TextEditingController quantityController;
  final TextEditingController lineTotalController;
  final VoidCallback onAdd;
  final TextEditingController itemDiscountController;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      children: [
        const SectionTitle(title: 'Bill Details'),
        DateField(
          labelWidth: labelWidth,
          label: 'Bill Date',
          text: dateText,
          onTap: onPickDate,
          validator: (_) => billDate == null ? 'BILL DATE is Required' : null,
        ),
        CustomTextFormedFiled(
          label: 'Bill Number',
          controller: billNumberController,
          hint: 'Auto generated',
          readOnly: true,
        ),
        CustomDropDown<ClientsModel>(
          key: ValueKey('client_${selectedClient?.id}'),
          label: 'Client Name',
          hint: 'Search or choose a client',
          value: selectedClient,
          enableSearch: true,
          entries: clients
              .map((e) => DropdownMenuEntry<ClientsModel>(
            value: e,
            label: e.name ?? '',
          ))
              .toList(),
          onChanged: onClientChanged,
          validator: (v) => v == null ? 'CLIENT NAME is Required' : null,
        ),
        const SizedBox(height: 8),
        const SectionTitle(title: 'Item Details'),
        CustomDropDown<InvoiceItem>(
          key: ValueKey('item_${selectedItem?.id}'),
          label: 'Item Name',
          hint: 'Search or choose an item',
          value: selectedItem,
          enableSearch: true,
          entries: items
              .map((e) => DropdownMenuEntry<InvoiceItem>(value: e, label: e.name))
              .toList(),
          onChanged: onItemChanged,
        ),        const SizedBox(height: 8),
        const SectionTitle(title: 'Item Details'),
        CustomDropDown<InvoiceItem>(
          label: 'Item Name',
          hint: 'Search or choose an item',
          value: selectedItem,
          enableSearch: true,
          entries: items
              .map(
                (e) => DropdownMenuEntry<InvoiceItem>(value: e, label: e.name),
              )
              .toList(),
          onChanged: onItemChanged,
        ),
        CustomTextFormedFiled(
          label: 'Selling Price',
          controller: sellPriceController,
          hint: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: decimal,
        ),
        CustomTextFormedFiled(
          label: 'Quantity',
          controller: quantityController,
          hint: '0',
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        CustomTextFormedFiled(
          label: 'Discount',
          controller: itemDiscountController,
          hint: '0.00',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: decimal,
        ),
        CustomTextFormedFiled(
          label: 'Total',
          controller: lineTotalController,
          hint: '0.00',
          readOnly: true,
        ),
        const SizedBox(height: 8),
        ButtonsRow(
          labelWidth: labelWidth,
          children: [
            ActionsButton(
              label: 'Add',
              color: const Color(0xFF0E7C56),
              hPad: 36,
              onPressed: onAdd,
            ),
          ],
        ),
      ],
    );
  }
}
