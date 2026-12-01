import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view/section/companies_table.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view/section/company_card_item.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view/section/company_data_card.dart';
import 'package:project/presentation/main_layout/tabs/company_data/presentation/view_model/company_data_view_model.dart';

import '../../../../../../core/resources/color/color_manger.dart';

class CompanyData extends StatefulWidget {
  const CompanyData({super.key});

  @override
  State<CompanyData> createState() => _CompanyDataState();
}

class _CompanyDataState extends State<CompanyData> {
  final _cardKey = GlobalKey<CompanyDataCardState>();

  @override
  void initState() {
    super.initState();
    context.read<CompanyDataCubit>().getAllCompanies();
  }

  void _edit(CompanyModel c) => _cardKey.currentState?.startEdit(c);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        final list = BlocBuilder<CompanyDataCubit, CompanyDataState>(
          builder: (context, state) {
            if (state.isFirstLoad) {
              return Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: AppLottie(
                    asset: LottieManger.loading,
                    repeat: true,

                    size: 100,
                    fallback: const CircularProgressIndicator(
                      color: ColorManger.primary,
                    ),
                  ),
                ),
              );
            }

            return isMobile
                ? _CompaniesList(companies: state.companies, onEdit: _edit)
                : CompaniesTable(companies: state.companies, onEdit: _edit);
          },
        );

        if (isMobile) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 48,
              vertical: isMobile ? 16 : 36,
            ),
            child: Column(
              children: [
                CompanyDataCard(key: _cardKey),
                const SizedBox(height: 16),
                list,
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              CompanyDataCard(key: _cardKey),
              const SizedBox(height: 16),
              Expanded(child: list),
            ],
          ),
        );
      },
    );
  }
}

class _CompaniesList extends StatelessWidget {
  final List<CompanyModel> companies;
  final void Function(CompanyModel) onEdit;

  const _CompaniesList({required this.companies, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    if (companies.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: AppLottie(
            asset: LottieManger.noItemInBox,
            size: 120,
            repeat: false,
            fallback: Text(
              'No companies yet',
              style: Style.semiBold14section,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: companies.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final c = companies[i];
        return CompanyCardItem(
          index: i + 1,
          company: c,
          onEdit: () => onEdit(c),
          onDelete: () => context.read<CompanyDataCubit>().removeCompany(c.id!),
        ).animate().fadeIn(delay: (80 * i).ms).slideY(begin: 0.1);
      },
    );
  }
}
