import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/widgets/custom_drop_down.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view_model/items_view_model.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';

import '../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/app_lottie.dart';
import '../../../../../../../core/resources/widgets/custom_text.dart';
import '../../../../../../../core/resources/widgets/show_feed_back.dart';

class ItemCard extends StatefulWidget {
  final ItemsModel? editingItem;
  final VoidCallback? onEditDone;

  const ItemCard({super.key, this.editingItem, this.onEditDone});

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _itemCodeController = TextEditingController();
  final _itemNameController = TextEditingController();
  final _sellPriceController = TextEditingController();
  final _buyPriceController = TextEditingController();
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  CompanyModel? _selectedCompany;
  TypesModel? _selectedType;
  UnitsModel? _selectedUnit;

  static const double _labelWidth = 140 + 16;

  static final _entryStyle = MenuItemButton.styleFrom(
    textStyle: Style.regular14input,
  );

  bool get _isEditing => widget.editingItem != null;

  @override
  void initState() {
    super.initState();
    if (widget.editingItem != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _fillForm(widget.editingItem);
      });
    }
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOutCubic));
    _enterCtrl.forward();
  }

  @override
  void didUpdateWidget(covariant ItemCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editingItem?.id != oldWidget.editingItem?.id) {
      _fillForm(widget.editingItem);
    }
  }

  @override
  void dispose() {
    _itemCodeController.dispose();
    _itemNameController.dispose();
    _sellPriceController.dispose();
    _buyPriceController.dispose();
    _enterCtrl.dispose();
    super.dispose();
  }

  void _fillForm(ItemsModel? item) {
    _itemCodeController.text = item?.itemCode?.toString() ?? '';
    _itemNameController.text = item?.name ?? '';
    _sellPriceController.text = item?.sellingPrice.toString() ?? '';
    _buyPriceController.text = item?.buyingPrice.toString() ?? '';
    _syncSelections(item);
  }

  void _syncSelections(ItemsModel? item) {
    final state = context.read<ItemsCubit>().state;
    setState(() {
      _selectedCompany = item == null
          ? null
          : state.companies.where((c) => c.id == item.companyId).firstOrNull;
      _selectedType = item == null
          ? null
          : state.types.where((t) => t.id == item.typeId).firstOrNull;
      _selectedUnit = item == null
          ? null
          : state.units.where((u) => u.id == item.unitId).firstOrNull;
    });
  }

  void _clearForm() {
    _itemCodeController.clear();
    _itemNameController.clear();
    _sellPriceController.clear();
    _buyPriceController.clear();
    setState(() {
      _selectedCompany = null;
      _selectedType = null;
      _selectedUnit = null;
    });
    _formKey.currentState?.reset();
  }

  void _cancel() {
    _clearForm();
    widget.onEditDone?.call();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final item = ItemsModel(
      id: widget.editingItem?.id,
      name: _itemNameController.text.trim(),
      sellingPrice: double.tryParse(_sellPriceController.text) ?? 0,
      buyingPrice: double.tryParse(_buyPriceController.text) ?? 0,
      companyId: _selectedCompany!.id!,
      typeId: _selectedType!.id!,
      unitId: _selectedUnit?.id,
    );

    final cubit = context.read<ItemsCubit>();
    if (_isEditing) {
      await cubit.updateItem(item);
      if (!mounted) return;
      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        text: "Item updated successfully",
        color: ColorManger.green,
        context: context,
      );
    } else {
      await cubit.addItem(item);
      if (!mounted) return;
      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        text: "Item added successfully",
        color: ColorManger.green,
        context: context,
      );
    }
  }


  String? _required(String? v, String name) =>
      (v == null || v.trim().isEmpty) ? '$name is Required' : null;

  List<DropdownMenuEntry<T>> _entries<T>(
    List<T> list,
    String Function(T) label,
  ) => list
      .map(
        (e) =>
            DropdownMenuEntry<T>(value: e, label: label(e), style: _entryStyle),
      )
      .toList();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
              decoration: BoxDecoration(
                color: ColorManger.white,
                borderRadius: BorderRadius.circular(12),
                border: Border(
                  left: BorderSide(color: ColorManger.primary, width: 4),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: ColorManger.cardShadow,
                    blurRadius: 12,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: BlocListener<ItemsCubit, ItemsState>(
                listenWhen: (p, c) =>
                    p.companies != c.companies ||
                    p.types != c.types ||
                    p.units != c.units,
                listener: (_, _) {
                  if (widget.editingItem != null) {
                    _syncSelections(widget.editingItem);
                  }
                },
                child: BlocConsumer<ItemsCubit, ItemsState>(
                  listenWhen: (p, c) => p.status != c.status,
                  listener: (context, state) {
                    if (state.status == ItemsStatus.added) {
                      _cancel();
                    } else if (state.status == ItemsStatus.updated) {
                      _cancel();
                    } else if (state.status == ItemsStatus.error) {
                      showFeedback(
                        asset: LottieManger.error,
                        fallbackIcon: Icons.error_outline,
                        text: state.error ?? "An error occurred",
                        color: ColorManger.red,
                        context: context,
                      );
                    }
                  },
                  builder: (context, state) {
                    final isSaving = state.status == ItemsStatus.saving;

                    return Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _header(),
                          const SizedBox(height: 24),

                          CustomTextFormedFiled(
                            label: "Item Code",
                            controller: _itemCodeController,
                            hint: 'Auto generated',
                            readOnly: true,
                          ),

                          CustomDropDown<CompanyModel>(
                            label: "Company Name",
                            hint: 'Search or choose a company',
                            value: _selectedCompany,
                            enableSearch: true,
                            entries: _entries(state.companies, (e) => e.name),
                            onChanged: (v) =>
                                setState(() => _selectedCompany = v),
                            validator: (v) =>
                                v == null ? 'Company is Required' : null,
                          ),
                          CustomDropDown<TypesModel>(
                            label: "Type Name",
                            hint: 'Search or choose a type',
                            value: _selectedType,
                            enableSearch: true,
                            entries: _entries(state.types, (e) => e.name),
                            onChanged: (v) => setState(() => _selectedType = v),
                            validator: (v) =>
                                v == null ? 'Type is Required' : null,
                          ),
                          CustomDropDown<UnitsModel>(
                            label: "Unit",
                            hint: 'Search or choose a unit',
                            value: _selectedUnit,
                            enableSearch: true,
                            entries: _entries(state.units, (e) => e.name),
                            onChanged: (v) => setState(() => _selectedUnit = v),
                            validator: (v) =>
                                v == null ? 'Unit is Required' : null,
                          ),
                          CustomTextFormedFiled(
                            label: "Item Name",
                            controller: _itemNameController,
                            validator: (v) => _required(v, 'Item Name'),
                          ),

                          CustomTextFormedFiled(
                            label: "Selling Price",
                            controller: _sellPriceController,
                            hint: '0.00',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            validator: (v) => _required(v, 'Selling Price'),
                          ),

                          CustomTextFormedFiled(
                            label: "Buying Price",
                            controller: _buyPriceController,
                            hint: '0.00',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            validator: (v) {
                              final err = _required(v, 'Buying Price');
                              if (err != null) return err;
                              final buy = double.tryParse(v!) ?? 0;
                              final sell =
                                  double.tryParse(_sellPriceController.text) ??
                                  0;
                              return buy > sell
                                  ? 'Buying price must be ≤ selling price'
                                  : null;
                            },
                          ),

                          const SizedBox(height: 8),

                          LayoutBuilder(
                            builder: (context, c) => Padding(
                              padding: EdgeInsets.only(
                                left: c.maxWidth < 480 ? 0 : _labelWidth,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ElevatedButton(
                                    onPressed: isSaving ? null : _cancel,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFC8294A),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 28,
                                        vertical: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text(
                                      'Cancel',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  ElevatedButton(
                                    onPressed: isSaving ? null : _save,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF0E7C56),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 36,
                                        vertical: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: isSaving
                                        ? const SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Text(
                                            'Save',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorManger.primary.withValues(alpha: 0.10),
          ),
          child: ClipOval(
            child: AppLottie(
              asset: _isEditing ? LottieManger.edit : LottieManger.items,
              size: 64,
              fallback: Icon(
                _isEditing ? Icons.edit_rounded : Icons.inventory_2_rounded,
                size: 30,
                color: ColorManger.primary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: Column(
              key: ValueKey(_isEditing),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: _isEditing ? 'Edit Item' : 'Items',
                  style: Style.bold22title,
                ),
                const SizedBox(height: 4),
                CustomText(
                  text: _isEditing
                      ? 'Update the item details.'
                      : 'Add an item you can sell later.',
                  style: Style.regular13subtitle,
                ),
              ],
            ),
          ),
        ),
        BlocBuilder<ItemsCubit, ItemsState>(
          buildWhen: (a, b) => a.companies.length != b.companies.length,
          builder: (context, state) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: ColorManger.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${state.items.length} items',
              style: TextStyle(
                color: ColorManger.primary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
