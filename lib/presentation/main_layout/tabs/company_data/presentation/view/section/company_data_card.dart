import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/core/resources/widgets/custom_text_formed_filed.dart';

import '../../../data/model/company_model.dart';
import '../../view_model/company_data_view_model.dart';
import 'action.dart';

class CompanyDataCard extends StatefulWidget {
  const CompanyDataCard({super.key});

  @override
  State<CompanyDataCard> createState() => CompanyDataCardState();
}

class CompanyDataCardState extends State<CompanyDataCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  CompanyModel? _editing;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void startEdit(CompanyModel company) {
    setState(() {
      _editing = company;
      _nameController.text = company.name;
    });
  }

  void _cancel() {
    _formKey.currentState?.reset();
    _nameController.clear();
    setState(() => _editing = null);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<CompanyDataCubit>();
    final name = _nameController.text.trim();

    if (_editing != null) {
      cubit.updateCompany(
        CompanyModel(id: _editing!.id, name: name,),
      );
    } else {
      cubit.addCompany(CompanyModel(name: name,));
    }
  }

  bool _isDuplicate(String message) {
    final m = message.toLowerCase();
    return m.contains('23505') ||
        m.contains('unique') ||
        m.contains('duplicate');
  }

  void _snack(String text, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: color,
          content: Text(text, style: TextStyle(color: ColorManger.white)),
        ),
      );
  }

  void _onStateChanged(BuildContext context, CompanyDataState state) {
    switch (state.status) {
      case CompanyDataStatus.added:
        _cancel();
        _snack('Company added successfully', ColorManger.success);

      case CompanyDataStatus.updated:
        _cancel();
        _snack('Company updated successfully', ColorManger.success);

      case CompanyDataStatus.removed:
        final editing = _editing;
        if (editing != null &&
            !state.companies.any((c) => c.id == editing.id)) {
          _cancel();
        }
        _snack('Company deleted', ColorManger.success);

      case CompanyDataStatus.error:
        final message = state.error ?? 'Something went wrong';
        _snack(
          _isDuplicate(message)
              ? 'COMPANY NAME has already existed before'
              : message,
          ColorManger.error,
        );

      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CompanyDataCubit, CompanyDataState>(
      listener: _onStateChanged,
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
                    text: _editing != null ? 'Edit Company' : 'Company Data',
                    style: Style.bold22title,
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    text: _editing != null
                        ? 'Update the company details.'
                        : 'Add a company to the system.',
                    style: Style.regular13subtitle,
                  ),
                  const SizedBox(height: 24),
                  CustomTextFormedFiled(
                    label: 'COMPANY NAME',
                    controller: _nameController,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Company Name is Required';
                      }

                      if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(v.trim())) {
                        return 'Company Name must contain letters only';
                      }

                      return null;
                    },                  ),
                  BlocBuilder<CompanyDataCubit, CompanyDataState>(
                    buildWhen: (a, b) => a.status != b.status,
                    builder: (context, state) => ActionButton(
                      isSaving: state.status == CompanyDataStatus.saving,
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