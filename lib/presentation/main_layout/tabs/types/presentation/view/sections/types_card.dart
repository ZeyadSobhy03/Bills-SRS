import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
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

class _TypesCardState extends State<TypesCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  CompanyOption? _company;

  @override
  void initState() {
    super.initState(); // لازم الأول
    context.read<TypesCubit>().init();
    _fill(widget.editing); // لو الكارت اتفتح وهو في وضع تعديل من البداية
  }

  @override
  void dispose() {
    _nameController.dispose();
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
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editing != null;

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
                    text: isEdit ? 'Edit Type' : 'Types',
                    style: Style.bold22title,
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    text: isEdit
                        ? 'Update the type details.'
                        : 'Add a type to categorize items later.',
                    style: Style.regular13subtitle,
                  ),
                  const SizedBox(height: 24),
                  BlocBuilder<TypesCubit, TypesState>(
                    buildWhen: (a, b) => a.companies != b.companies,
                    builder: (context, state) => CustomDropDown<CompanyOption>(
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
    );
  }
}
