import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';

import '../../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../data/model/sales_report_row.dart';

class SalesTable extends StatelessWidget {
  const SalesTable({
    super.key,
    required this.headers,
    required this.searched,
    required this.rows,
    this.tableMinWidth = 0,
    this.flex = const [],
  });

  final List<String> headers;
  final bool searched;
  final List<SalesReportRow> rows;
  final double tableMinWidth;
  final List<double> flex;

  static const _mobileBreakpoint = 600.0;

  String _fmt(double v) => v.toStringAsFixed(2);

  String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String get _emptyText =>
      searched ? 'No sales in this period.' : 'Choose a period to see sales.';

  Color _restColor(double rest) =>
      rest > 0 ? ColorManger.red : ColorManger.green;

  Widget _badge(double rest) {
    final paid = rest <= 0;
    final color = paid ? ColorManger.green : ColorManger.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        paid ? 'Paid' : ' ${_fmt(rest)}',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final header = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text('Sales', style: Style.bold12tableHeader.copyWith(fontSize: 15)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: ColorManger.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${rows.length}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: ColorManger.primary,
              ),
            ),
          ),
        ],
      ),
    );

    final empty = Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Center(
        child: AppLottie(
          asset: LottieManger.noItemInBox,
          size: 120,
          repeat: false,
          fallback: Text(
            _emptyText,
            style: Style.semiBold14section.copyWith(color: Colors.grey),
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, c) {
        final isMobile = c.maxWidth < _mobileBreakpoint;

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [header, rows.isEmpty ? empty : _buildCards()],
          );
        }

        return Column(
          children: [
            header,
            if (rows.isEmpty)
              empty
            else
              LayoutBuilder(builder: (context, c) => _buildTable(c.maxWidth)),
          ],
        );
      },
    );
  }

  Widget _buildTable(double maxWidth) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: maxWidth),
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(ColorManger.white),
          headingTextStyle: Style.bold12tableHeader,
          dataTextStyle: Style.regular13tableCell,
          dividerThickness: 1,
          columns: [
            for (final h in headers) DataColumn(label: Text(h.toUpperCase())),
            const DataColumn(label: Text('STATUS')),
          ],
          rows: [
            for (final r in rows)
              DataRow(
                cells: [
                  DataCell(
                    Text(
                      '#${r.billNumber}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataCell(Text(_date(r.date))),
                  DataCell(Text(r.client)),
                  DataCell(
                    Text(
                      _fmt(r.net),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  DataCell(Text(_fmt(r.paid))),
                  DataCell(
                    Text(
                      _fmt(r.rest),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _restColor(r.rest),
                      ),
                    ),
                  ),
                  DataCell(_badge(r.rest)),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // ───── Phone ─────
  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: rows.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final r = rows[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: ColorManger.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ColorManger.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Invoice #${r.billNumber}',
                          style: Style.bold12tableHeader.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${r.client} • ${_date(r.date)}',
                          style: Style.regular13tableCell.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _badge(r.rest),
                ],
              ),
              const Divider(height: 20, color: ColorManger.divider),
              Row(
                children: [
                  _stat('Net', _fmt(r.net)),
                  _stat('Paid', _fmt(r.paid)),
                  _stat('Rest', _fmt(r.rest), color: _restColor(r.rest)),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(delay: (80 * i).ms).slideY(begin: 0.1);
      },
    );
  }

  Widget _stat(String label, String value, {Color? color}) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Style.bold12tableHeader.copyWith(
            fontSize: 10,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Style.regular13tableCell.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    ),
  );
}
