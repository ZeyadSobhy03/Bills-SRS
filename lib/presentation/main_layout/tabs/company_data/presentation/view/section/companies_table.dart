import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../data/model/company_model.dart';
import '../../view_model/company_data_view_model.dart';
import 'icon_btn.dart';

class CompaniesTable extends StatelessWidget {
  const CompaniesTable({super.key, required this.companies, required this.onEdit});
  final List<CompanyModel> companies;
  final void Function(CompanyModel) onEdit;


  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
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
            child: companies.isEmpty
                ? const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'No companies yet',
                  style: Style.regular13emptyState,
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
                      index: const Text('#',
                          style: Style.bold12tableHeader),
                      name: const Text('COMPANY NAME',
                          style: Style.bold12tableHeader),

                      actions: const Text('ACTIONS',
                          style: Style.bold12tableHeader),
                    ),
                    for (final (i, c) in companies.indexed)
                      _row(
                        index: Text('${i + 1}',
                            style: Style.regular13tableCell),
                        name: Text(c.name,
                            style: Style.regular13tableCell,
                            overflow: TextOverflow.ellipsis),

                        actions: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            iconBtn(
                              Icons.edit_outlined,
                              ColorManger.primary,
                                  () => onEdit(c),
                            ),
                            const SizedBox(width: 4),
                            iconBtn(
                              Icons.delete_outline,
                              Colors.red,
                                  () => context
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
      padding:
      EdgeInsets.symmetric(horizontal: 24, vertical: isHeader ? 14 : 8),
      decoration: BoxDecoration(
        color: isHeader ? ColorManger.white : null,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          SizedBox(width: 40, child: index),
          Expanded(flex: 3, child: name),
          const SizedBox(width: 16),
          const SizedBox(width: 16),
          SizedBox(width: 96, child: actions),
        ],
      ),
    );
  }
}
