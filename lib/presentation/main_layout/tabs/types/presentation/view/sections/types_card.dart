import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';
import 'package:project/core/resources/widgets/show_feed_back.dart';

import '../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/app_lottie.dart';
import '../../../../../../../core/resources/widgets/custom_drop_down.dart';
import '../../../../../../../core/resources/widgets/custom_text.dart';
import '../../../../company_data/presentation/view/section/action.dart';
import '../../../data/model/types_model.dart';
import '../../view_model/types_view_model.dart';

class TypesCard extends StatefulWidget {
  const TypesCard({super.key, this.editing, required this.onDone});

  final TypesModel? editing;
  final VoidCallback onDone;

  @override
  State<TypesCard> createState() => _TypesCardState();
}

class _TypesCardState extends State<TypesCard>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  CompanyOption? _company;
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    context.read<TypesCubit>().init();
    _fill(widget.editing);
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
  void dispose() {
    _nameController.dispose();
    _enterCtrl.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant TypesCard old) {
    super.didUpdateWidget(old);
    if (widget.editing != old.editing) {
      setState(() => _fill(widget.editing));
    }
  }

  CompanyOption? _findCompany(String? id) {
    if (id == null) return null;
    final companies = context.read<TypesCubit>().state.companies;
    return companies.where((c) => c.id == id).firstOrNull;
  }

  void _fill(TypesModel? t) {
    _nameController.text = t?.name ?? '';
    _company = _findCompany(t?.companyId);
  }

  void _clear() {
    _nameController.clear();
    setState(() => _company = null);
    _formKey.currentState?.reset();
  }

  void _cancel() {
    _clear();
    widget.onDone();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<TypesCubit>().save(
      TypesModel(
        id: widget.editing?.id,
        companyId: _company!.id,
        name: _nameController.text.trim(),
      ),
    );
    showFeedback(
      asset: LottieManger.success,
      fallbackIcon: Icons.check_circle_outline_rounded,
      text: "Types add Success",
      color: ColorManger.green,
      context: context,
    );
  }

  Widget _buildHeader() {
    final isEdit = widget.editing != null;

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
              asset: isEdit ? LottieManger.edit : LottieManger.types,
              size: 64,
              fallback: Icon(
                isEdit ? Icons.edit_rounded : Icons.category_rounded,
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
              key: ValueKey(isEdit),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: isEdit ? 'Edit Types' : 'Types',
                  style: Style.bold22title,
                ),
                const SizedBox(height: 4),
                CustomText(
                  text: isEdit
                      ? 'Update the type details.'
                      : 'Add a type to categorize items later.',
                  style: Style.regular13subtitle,
                ),
              ],
            ),
          ),
        ),
        BlocBuilder<TypesCubit, TypesState>(
          buildWhen: (a, b) => a.types.length != b.types.length,
          builder: (context, state) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: ColorManger.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${state.types.length} Types',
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

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TypesCubit, TypesState>(
          listenWhen: (_, s) => s.saved,
          listener: (_, _) => _cancel(),
        ),
        BlocListener<TypesCubit, TypesState>(
          listenWhen: (a, b) => a.companies != b.companies,
          listener: (_, _) {
            final id = _company?.id ?? widget.editing?.companyId;
            setState(() => _company = _findCompany(id));
          },
        ),
      ],
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: Align(
            alignment: Alignment.topLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: ColorManger.white,
                  border: Border(
                    left: BorderSide(color: ColorManger.primary, width: 4),
                  ),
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
                      _buildHeader(),
                      const SizedBox(height: 24),
                      BlocBuilder<TypesCubit, TypesState>(
                        buildWhen: (a, b) => a.companies != b.companies,
                        builder: (context, state) =>
                            CustomDropDown<CompanyOption>(
                              enabled: state.companies.isNotEmpty,
                              label: 'COMPANY NAME',
                              hint: 'Search or choose a company',
                              value: _company,

                              enableSearch: true,

                              entries: state.companies
                                  .map(
                                    (c) => DropdownMenuEntry<CompanyOption>(
                                      value: c,
                                      label: c.name,
                                    ),
                                  )
                                  .toList(),

                              onChanged: (c) {
                                setState(() => _company = c);
                              },

                              validator: (c) =>
                                  c == null ? 'COMPANY NAME is Required' : null,
                            ),
                      ),
                      CustomTextFormedFiled(
                        label: 'TYPE NAME',
                        controller: _nameController,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'TYPE NAME is Required'
                            : null,
                      ),
                      BlocBuilder<TypesCubit, TypesState>(
                        buildWhen: (a, b) => a.saving != b.saving,
                        builder: (context, state) => ActionButton(
                          isSaving: state.saving,
                          onCancel: _cancel,
                          onSave: _save,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
