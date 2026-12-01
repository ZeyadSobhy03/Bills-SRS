import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/assets/svg_manger.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';

import '../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/company_model.dart';
import '../../view_model/company_data_view_model.dart';

class CompaniesTable extends StatefulWidget {
  const CompaniesTable({
    super.key,
    required this.companies,
    required this.onEdit,
  });

  final List<CompanyModel> companies;
  final void Function(CompanyModel) onEdit;

  static const double _indexColW = 48;
  static const double _badgeSize = 28;
  static const double _actionsColW = 96;

  @override
  State<CompaniesTable> createState() => _CompaniesTableState();
}

class _CompaniesTableState extends State<CompaniesTable>
    with SingleTickerProviderStateMixin {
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
    // TODO: implement dispose
    super.dispose();
    _enterCtrl.dispose();
  }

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
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(width: 4, color: ColorManger.primary),
                    ),
                    widget.companies.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(
                              child: AppLottie(
                                asset: LottieManger.noItemInBox,
                                size: 120,
                                fallback: Text(
                                  'No companies yet',
                                  style: Style.regular13emptyState,
                                ),
                              ),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(8),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  _row(
                                    isHeader: true,
                                    index: const Text(
                                      '#',
                                      style: Style.bold12tableHeader,
                                    ),
                                    name: const Text(
                                      'COMPANY NAME',
                                      style: Style.bold12tableHeader,
                                    ),
                                    actions: const Text(
                                      'ACTIONS',
                                      style: Style.bold12tableHeader,
                                    ),
                                  ),
                                  for (final (i, c) in widget.companies.indexed)
                                    _row(
                                      index: Container(
                                        width: CompaniesTable._badgeSize,
                                        height: CompaniesTable._badgeSize,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: ColorManger.primary.withValues(
                                            alpha: 0.1,
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          '${i + 1}',
                                          style: const TextStyle(
                                            color: ColorManger.primary,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                      name: Text(
                                        c.name,
                                        style: Style.regular13tableCell,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      actions: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SvgIconBtn(
                                            asset: SvgManger.edit,
                                            color: ColorManger.primary,
                                            effect: IconHoverEffect.tilt,
                                            tooltip: 'Edit',
                                            onTap: () => widget.onEdit(c),
                                          ),
                                          const SizedBox(width: 4),
                                          SvgIconBtn(
                                            asset: SvgManger.delete,
                                            color: ColorManger.red,
                                            effect: IconHoverEffect.shake,
                                            tooltip: 'Delete',
                                            onTap: () => context
                                                .read<CompanyDataCubit>()
                                                .removeCompany(c.id!),
                                          ),
                                        ],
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
    );
  }

  Widget _row({
    bool isHeader = false,
    required Widget index,
    required Widget name,
    required Widget actions,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: isHeader ? 14 : 8,
      ),
      decoration: BoxDecoration(
        color: isHeader ? ColorManger.white : null,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: CompaniesTable._indexColW,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: CompaniesTable._badgeSize,
                child: Center(child: index),
              ),
            ),
          ),
          Expanded(
            child: Align(alignment: Alignment.centerLeft, child: name),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: CompaniesTable._actionsColW,
            child: Center(child: actions),
          ),
        ],
      ),
    );
  }
}
