import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/core/resources/widgets/show_feed_back.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/presentation/view/section/section_card.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/presentation/view/sections/sales_table.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/presentation/view_model/sales_report_view_model.dart';

import '../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../core/resources/widgets/app_lottie.dart';
import '../../data/services/sales_report_exporter.dart';

class SalesReport extends StatefulWidget {
  const SalesReport({super.key});

  @override
  State<SalesReport> createState() => _SalesReportState();
}

class _SalesReportState extends State<SalesReport>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  static const _green = Color(0xFF0E7C56);

  static const _headers = ['Bill No.', 'Date', 'Client', 'Net', 'Paid', 'Rest'];
  static const _flex = [1.4, 1.2, 2.0, 1.0, 1.0, 1.0];

  @override
  void initState() {
    super.initState();
    context.read<SalesReportCubit>().init();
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
    super.dispose();
  }

  String _fmt(double v) => v.toStringAsFixed(2);

  String _date(DateTime d) =>
      '${d.month.toString().padLeft(2, '0')}/'
      '${d.day.toString().padLeft(2, '0')}/${d.year}';

  Future<void> _export(SalesReportState s, {required bool pdf}) async {
    final rows = s.filtered;

    if (rows.isEmpty) {
      showFeedback(
        asset: LottieManger.error,
        fallbackIcon: Icons.error_outline,
        color: ColorManger.red,
        text: "No data to export",
        context: context,
      );
      return;
    }

    try {
      final args = (
        rows: rows,
        from: s.from,
        to: s.to,
        client: s.client,
        totalNet: s.totalNet,
        totalPaid: s.totalPaid,
        totalRest: s.totalRest,
      );

      final path = pdf
          ? await SalesReportExporter.exportPdf(
              rows: args.rows,
              from: args.from,
              to: args.to,
              client: args.client,
              totalNet: args.totalNet,
              totalPaid: args.totalPaid,
              totalRest: args.totalRest,
            )
          : await SalesReportExporter.exportExcel(
              rows: args.rows,
              from: args.from,
              to: args.to,
              client: args.client,
              totalNet: args.totalNet,
              totalPaid: args.totalPaid,
              totalRest: args.totalRest,
            );

      debugPrint('Exported to: $path');
if(!mounted) return;
      showFeedback(
        asset: LottieManger.success,
        fallbackIcon: Icons.check_circle_outline,
        color: ColorManger.green,
        text: "Exported successfully to:\n$path",
        context: context,
      );
    } catch (e) {
      showFeedback(
        asset: LottieManger.error,
        fallbackIcon: Icons.error_outline,
        color: ColorManger.red,
        text: "Export failed: $e",
        context: context,
      );
    }
  }

  Future<void> _pick(DateTime current, ValueChanged<DateTime> onPicked) async {
    final d = await showDatePicker(
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Colors.blue,
            onPrimary: Colors.white,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (d != null) onPicked(d);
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
              asset: LottieManger.salesReport,
              size: 64,
              fallback: Icon(
                Icons.bar_chart_rounded,
                size: 30,
                color: ColorManger.primary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        CustomText(text: 'Sales Report', style: Style.logo17),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SalesReportCubit>();

    return BlocConsumer<SalesReportCubit, SalesReportState>(
      listenWhen: (_, s) => s.error != null,
      listener: (context, state) {
        if (state.error != null) {
          showFeedback(
            asset: LottieManger.error,
            fallbackIcon: Icons.error_outline,
            text: state.error ?? '',
            color: ColorManger.error,
            context: context,
          );
        }
      },
      builder: (context, state) {
        final rows = state.filtered;

        return Padding(
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _header(),
                    const SizedBox(height: 16),
                    SectionCard(
                      children: [
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            _dateField(
                              'From',
                              state.from,
                              () => _pick(state.from, cubit.setFrom),
                            ),
                            _dateField(
                              'To',
                              state.to,
                              () => _pick(state.to, cubit.setTo),
                            ),
                            SizedBox(
                              // width: 240,
                              child: DropdownButtonFormField<String>(
                                dropdownColor: ColorManger.white,

                                initialValue: state.client,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  suffixIconColor: ColorManger.primary,
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: ColorManger.primary,
                                    ),
                                  ),
                                  labelText: 'Client',
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: ColorManger.primary,
                                    ),
                                  ),

                                  isDense: true,
                                ),
                                items: [
                                  for (final n in state.clientNames)
                                    DropdownMenuItem(value: n, child: Text(n)),
                                ],
                                onChanged: cubit.setClient,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: cubit.clearFilters,
                              icon: Icon(
                                Icons.clear,
                                color: ColorManger.primary,
                              ),
                              label: Text(
                                'Clear',
                                style: TextStyle(color: ColorManger.primary),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: rows.isEmpty
                                  ? null
                                  : () => _export(state, pdf: true),
                              icon: const Icon(Icons.picture_as_pdf_outlined),
                              label: const Text('PDF'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: ColorManger.red,
                                side: BorderSide(color: ColorManger.red),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: rows.isEmpty
                                  ? null
                                  : () => _export(state, pdf: false),
                              icon: const Icon(Icons.table_chart_outlined),
                              label: const Text('Excel'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _green,
                                side: BorderSide(color: _green),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorManger.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          _stat(
                            'Invoices',
                            '${rows.length}',
                            ColorManger.primary,
                          ),
                          _stat(
                            'Total Net',
                            _fmt(state.totalNet),
                            ColorManger.primary,
                          ),
                          _stat('Total Paid', _fmt(state.totalPaid), _green),
                          _stat(
                            'Total Rest',
                            _fmt(state.totalRest),
                            state.totalRest > 0 ? ColorManger.red : _green,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    SectionCard(
                      children: [
                        if (state.loading)
                          Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(
                              child: AppLottie(
                                asset: LottieManger.loading,
                                size: 120,
                                repeat: true,
                                fallback: CircularProgressIndicator(
                                  color: ColorManger.primary,
                                ),
                              ),
                            ),
                          )
                        else
                          SalesTable(
                            tableMinWidth: 700,
                            flex: _flex,
                            headers: _headers,
                            searched: true,
                            rows: rows,
                          ),
                      ],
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

  Widget _dateField(String label, DateTime value, VoidCallback onTap) {
    return SizedBox(
      child: InkWell(
        onTap: onTap,
        child: InputDecorator(
          decoration: InputDecoration(
            labelStyle: TextStyle(color: ColorManger.primary),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorManger.primary),
            ),
            labelText: label,
            border: const OutlineInputBorder(
              borderSide: BorderSide(color: ColorManger.primary),
            ),
            isDense: true,
            suffixIcon: Icon(
              Icons.calendar_today,
              size: 18,
              color: ColorManger.primary,
            ),
          ),
          child: Text(
            _date(value),
            style: TextStyle(fontSize: 14, color: ColorManger.primary),
          ),
        ),
      ),
    );
  }

  Widget _stat(String label, String value, Color color) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: Style.bold12tableHeader.copyWith(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
