import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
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

class CompanyDataCardState extends State<CompanyDataCard>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  CompanyModel? _editing;

  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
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

  @override
  void dispose() {
    _enterCtrl.dispose();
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
      cubit.updateCompany(CompanyModel(id: _editing!.id, name: name));
    } else {
      cubit.addCompany(CompanyModel(name: name));
    }
  }

  bool _isDuplicate(String message) {
    final m = message.toLowerCase();
    return m.contains('23505') ||
        m.contains('unique') ||
        m.contains('duplicate');
  }



  Future<void> _showFeedback({
    required String asset,
    required IconData fallbackIcon,
    required String text,
    required Color color,
  }) async {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black26,
      builder: (ctx) {
        Future.delayed(const Duration(milliseconds: 1600), () {
          if (ctx.mounted && Navigator.of(ctx).canPop()) {
            Navigator.of(ctx).pop();
          }
        });
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: ColorManger.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppLottie(
                  asset: asset,
                  size: 110,
                  repeat: false,
                  fallback: Icon(fallbackIcon, size: 64, color: color),
                ),
                const SizedBox(height: 8),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onStateChanged(BuildContext context, CompanyDataState state) {
    switch (state.status) {
      case CompanyDataStatus.added:
        _cancel();
        _showFeedback(
          asset: LottieManger.successCheck,
          fallbackIcon: Icons.check_circle_rounded,
          text: 'Company added successfully',
          color: ColorManger.success,
        );

      case CompanyDataStatus.updated:
        _cancel();
        _showFeedback(
          asset: LottieManger.successCheck,
          fallbackIcon: Icons.check_circle_rounded,
          text: 'Company updated successfully',
          color: ColorManger.success,
        );

      case CompanyDataStatus.removed:
        final editing = _editing;
        if (editing != null &&
            !state.companies.any((c) => c.id == editing.id)) {
          _cancel();
        }
        _showFeedback(
          asset: LottieManger.successCheck,
          fallbackIcon: Icons.check_circle_rounded,
          text: 'Company removed successfully',
          color: ColorManger.success,
        );

      case CompanyDataStatus.error:
        final message = state.error ?? 'Something went wrong';

    _showFeedback(
          asset: LottieManger.error,
          fallbackIcon: Icons.error_outline_rounded,
          text: _isDuplicate(message)
              ? 'Company name already exists'
              : 'Error: $message',
          color: ColorManger.error,
        );


      default:
        break;
    }
  }

  Widget _buildHeader() {
    final isEdit = _editing != null;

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
              asset: isEdit ? LottieManger.edit : LottieManger.company,
              size: 64,
              fallback: Icon(
                isEdit ? Icons.edit_rounded : Icons.business_rounded,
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
                  text: isEdit ? 'Edit Company' : 'Company Data',
                  style: Style.bold22title,
                ),
                const SizedBox(height: 4),
                CustomText(
                  text: isEdit
                      ? 'Update the company details.'
                      : 'Add a company to the system.',
                  style: Style.regular13subtitle,
                ),
              ],
            ),
          ),
        ),
        BlocBuilder<CompanyDataCubit, CompanyDataState>(
          buildWhen: (a, b) => a.companies.length != b.companies.length,
          builder: (context, state) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: ColorManger.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${state.companies.length} companies',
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
    final isEdit = _editing != null;

    return BlocListener<CompanyDataCubit, CompanyDataState>(
      listener: _onStateChanged,
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: Align(
            alignment: Alignment.topLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ColorManger.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isEdit
                        ? ColorManger.primary.withValues(alpha: 0.5)
                        : Colors.transparent,
                    width: 1.5,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: ColorManger.cardShadow,
                      blurRadius: 18,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: Container(width: 5, color: ColorManger.primary),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 28,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(),
                              const SizedBox(height: 24),
                              CustomTextFormedFiled(
                                label: 'COMPANY NAME',
                                controller: _nameController,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Company Name is Required';
                                  }
                                  if (!RegExp(r'^[a-zA-Z\s]+$')
                                      .hasMatch(v.trim())) {
                                    return 'Company Name must contain letters only';
                                  }
                                  return null;
                                },
                              ),
                              BlocBuilder<CompanyDataCubit, CompanyDataState>(
                                buildWhen: (a, b) => a.status != b.status,
                                builder: (context, state) => ActionButton(
                                  isSaving:
                                      state.status == CompanyDataStatus.saving,
                                  onCancel: _cancel,
                                  onSave: _save,
                                ),
                              ),
                            ],
                          ),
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
