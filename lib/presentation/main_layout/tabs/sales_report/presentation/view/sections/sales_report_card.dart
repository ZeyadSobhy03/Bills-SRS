import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/style/style.dart';
import 'package:project/core/resources/widgets/custom_text.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/presentation/view/sections/sales_table.dart';

import '../../../../sales_invoice/presentation/view/section/action_button.dart';
import '../../../../sales_invoice/presentation/view/section/buttons_row.dart';
import '../../../../sales_invoice/presentation/view/section/date_field.dart';
import '../../../../sales_invoice/presentation/view/section/section_card.dart';
import '../../../data/model/sales_report_row.dart';
class SalesReportCard extends StatefulWidget {
  const SalesReportCard({super.key});

  @override
  State<SalesReportCard> createState() => _SalesReportCardState();
}

class _SalesReportCardState extends State<SalesReportCard> {
  DateTime? _from;
  DateTime? _to;

  bool _searched = false; // لسه ماضغطش Show Report
  List<SalesReportRow> _rows = [];

  static const double _labelWidth = 140 + 16;
  static const double _tableMinWidth = 700;

  static const _headers = [
    'Bill Number',
    'Date',
    'Client',
    'The Net',
    'Paid Up',
    'The Rest',
  ];
  static const _flex = [1.4, 1.2, 1.6, 1.1, 1.1, 1.1];

  // ───── helpers ─────
  String _dateText(DateTime? d) => d == null
      ? ''
      : '${d.month.toString().padLeft(2, '0')}/'
      '${d.day.toString().padLeft(2, '0')}/${d.year}';


  void _snack(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  // ───── actions ─────
  Future<void> _pick({required bool isFrom}) async {
    final initial = (isFrom ? _from : _to) ?? DateTime.now();
    final picked = await showDatePicker(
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
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() => isFrom ? _from = picked : _to = picked);
  }

  void _cancel() {
    setState(() {
      _from = null;
      _to = null;
      _searched = false;
      _rows = [];
    });
  }

  void _showReport() {
    if (_from == null || _to == null) {
      _snack('Choose both From and To dates');
      return;
    }
    if (_from!.isAfter(_to!)) {
      _snack('From date must be before To date');
      return;
    }

    // TODO: replace with data from your cubit / repository
    // (filter by _from & _to)
    final result = <SalesReportRow>[];

    setState(() {
      _rows = result;
      _searched = true;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: SectionCard(
        children: [
          CustomText(text: 'Sales Report', style: Style.bold22title),
          const SizedBox(height: 4),
          CustomText(
            text: 'Choose a period to review your sales.',
            style: Style.regular13subtitle,
          ),
          const SizedBox(height: 24),
          DateField(
            labelWidth: _labelWidth,
            label: 'From',
            text: _dateText(_from),
            onTap: () => _pick(isFrom: true),
          ),
          DateField(
            labelWidth: _labelWidth,
            label: 'To',
            text: _dateText(_to),
            onTap: () => _pick(isFrom: false),
          ),
          const SizedBox(height: 8),
          ButtonsRow(
            labelWidth: _labelWidth,
            children: [
              ActionsButton(
                label: 'Cancel',
                color: const Color(0xFFC8294A),
                hPad: 28,
                onPressed: _cancel,
              ),
              const SizedBox(width: 12),
              ActionsButton(
                label: 'Show Report',
                color: const Color(0xFF0E7C56),
                hPad: 28,
                onPressed: _showReport,
              ),
            ],
          ),
          const SizedBox(height: 32),
          SalesTable(
            tableMinWidth: _tableMinWidth,
            flex: _flex,
            headers: _headers,
            searched: _searched,
            rows: _rows,
          ),        ],
      ),
    );
  }
}