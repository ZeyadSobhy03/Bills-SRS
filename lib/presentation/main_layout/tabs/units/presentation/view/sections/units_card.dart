import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/core/resources/widgets/show_feed_back.dart';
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

class _UnitsCardState extends State<UnitsCard> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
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
    _enterCtrl.dispose();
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
        UnitsModel(id: widget.editingUnit!.id, name: name),
      );
      if (!mounted) return;
      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        text: "Unit update successfully",
        color: ColorManger.green,
        context: context,
      );
    } else {
      await cubit.addUnit(UnitsModel(name: name));
      if (!mounted) return;
      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        text: "Unit add successfully",
        color: ColorManger.green,
        context: context,
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UnitsCubit, UnitsState>(
      listener: (context, state) {
        if (state is UnitsLoading) {
          AppLottie(
            asset: LottieManger.loading,
            size: 120,
            repeat: true,
            fallback: const CircularProgressIndicator(
              color: ColorManger.primary,
            ),
          );
        }
        if (state is UnitAdded) {
          _cancel();
          //  _showSnack('Unit added successfully!', ColorManger.green);
        } else if (state is UnitUpdated) {
          _cancel();
          //  _showSnack('Unit updated successfully!', ColorManger.green);
        } else if (state is UnitsError) {
          showFeedback(
            asset: LottieManger.error,
            fallbackIcon: Icons.error_outline,
            text: state.message,
            color: ColorManger.error,
            context: context,
          );
        }
      },
      builder: (context, state) {
        final isSaving = state is UnitsSaving;
        return FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
                  decoration: BoxDecoration(
                    color: ColorManger.white,
                    borderRadius: BorderRadius.circular(14),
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _header(),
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
            ),
          ),
        );
      },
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
              asset: _isEditing ? LottieManger.edit : LottieManger.units,
              size: 64,
              fallback: Icon(
                _isEditing ? Icons.edit_rounded : Icons.straighten_rounded,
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
              ],
            ),
          ),
        ),
        BlocBuilder<UnitsCubit, UnitsState>(
          buildWhen: (_, current) => current is UnitsLoaded,
          builder: (context, state) {
            final count = state is UnitsLoaded ? state.units.length : 0;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: ColorManger.primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$count ${count == 1 ? 'unit' : 'units'}',
                style: const TextStyle(
                  color: ColorManger.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            );
          },
        ),
      ],
    );
  }}
