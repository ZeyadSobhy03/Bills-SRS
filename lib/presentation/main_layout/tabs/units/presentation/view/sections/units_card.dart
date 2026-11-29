import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view_model/units_view_model.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/custom_text.dart';
import '../../../../../../../core/resources/widgets/custom_text_formed_filed.dart';
import '../../../../company_data/presentation/view/section/action.dart';

class UnitsCard extends StatefulWidget {
  final UnitsModel? editingUnit;
  final VoidCallback? onEditDone;

  const UnitsCard({super.key, this.editingUnit, this.onEditDone});

  @override
  State<UnitsCard> createState() => _UnitsCardState();
}

class _UnitsCardState extends State<UnitsCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  bool get _isEditing => widget.editingUnit != null;

  @override
  void didUpdateWidget(covariant UnitsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editingUnit?.id != oldWidget.editingUnit?.id) {
      _nameController.text = widget.editingUnit?.name ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _nameController.clear();
    _formKey.currentState?.reset();
  }

  void _cancel() {
    _clearForm();
    widget.onEditDone?.call();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final cubit = context.read<UnitsCubit>();

    if (_isEditing) {
      await cubit.updateUnit(
        UnitsModel(id: widget.editingUnit!.id, name: name,),
      );
    } else {
      await cubit.addUnit(UnitsModel(name: name, ));
    }
  }

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UnitsCubit, UnitsState>(
      listener: (context, state) {
        if (state is UnitAdded) {
          _cancel();
          _showSnack('Unit added successfully!', ColorManger.green);
        } else if (state is UnitUpdated) {
          _cancel();
          _showSnack('Unit updated successfully!', ColorManger.green);
        } else if (state is UnitsError) {
          _showSnack(state.message, ColorManger.red);
        }
      },
      builder: (context, state) {
        final isSaving = state is UnitsSaving;
        return Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
              decoration: BoxDecoration(
                color: ColorManger.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: ColorManger.cardShadow,
                    blurRadius: 12,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _isEditing ? 'Edit Unit' : 'Units',
                      style: Style.bold22title,
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      text: _isEditing
                          ? 'Update the unit details.'
                          : 'Add a unit of measure.',
                      style: Style.regular13subtitle,
                    ),
                    const SizedBox(height: 24),
                    CustomTextFormedFiled(
                      label: 'Unit Name',
                      controller: _nameController,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Unit Name is required'
                          : null,
                    ),
                    ActionButton(
                      isSaving: isSaving,
                      onCancel: _cancel,
                      onSave: _save,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}