import 'dart:typed_data';

import 'package:excel_plus/excel_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../data/model/sales_report_row.dart';

class SalesReportExporter {
  static const _headers = ['Bill No.', 'Date', 'Client', 'Net', 'Paid', 'Rest'];

  static String _fmt(double v) => v.toStringAsFixed(2);

  static String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String _fileName(DateTime from, DateTime to) =>
      'sales_report_${_date(from)}_to_${_date(to)}';

  static String _subtitle(DateTime from, DateTime to, String? client) =>
      'From ${_date(from)}  To ${_date(to)}'
      '${client != null ? '  |  Client: $client' : ''}';

  // ───── PDF ─────
  static Future<String> exportPdf({
    required List<SalesReportRow> rows,
    required DateTime from,
    required DateTime to,
    String? client,
    required double totalNet,
    required double totalPaid,
    required double totalRest,
  }) async {
    final font = await PdfGoogleFonts.cairoRegular();
    final bold = await PdfGoogleFonts.cairoBold();

    final doc = pw.Document(
      theme: pw.ThemeData.withFont(base: font, bold: bold),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        footer: (ctx) => pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            'Page ${ctx.pageNumber} / ${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
        ),
        build: (_) => [
          pw.Text(
            'Sales Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            _subtitle(from, to, client),
            style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: _headers,
            data: [
              for (final r in rows)
                [
                  '#${r.billNumber}',
                  _date(r.date),
                  r.client,
                  _fmt(r.net),
                  _fmt(r.paid),
                  _fmt(r.rest),
                ],
            ],
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
              fontSize: 10,
            ),
            headerDecoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xFF1E3A8A),
            ),
            cellStyle: const pw.TextStyle(fontSize: 10),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerLeft,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
            },
            oddRowDecoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xFFF3F5FA),
            ),
            cellPadding: const pw.EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 5,
            ),
          ),
          pw.SizedBox(height: 16),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Invoices: ${rows.length}'),
                pw.Text('Total Net: ${_fmt(totalNet)}'),
                pw.Text('Total Paid: ${_fmt(totalPaid)}'),
                pw.Text('Total Rest: ${_fmt(totalRest)}'),
              ],
            ),
          ),
        ],
      ),
    );

    final result = await FilePicker.saveFile(
      dialogTitle: 'Save report',
      fileName: '${_fileName(from, to)}.pdf',
      bytes: await doc.save(),
    );
    return result?.path ?? '';
  }

  // ───── Excel ─────
  static Future<String> exportExcel({
    required List<SalesReportRow> rows,
    required DateTime from,
    required DateTime to,
    String? client,
    required double totalNet,
    required double totalPaid,
    required double totalRest,
  }) async {
    const sheetName = 'Sales Report';
    final excel = Excel.createExcel();
    final sheet = excel[sheetName];
    excel.delete('Sheet1');

    sheet.appendRow([TextCellValue('Sales Report')]);
    sheet.appendRow([TextCellValue(_subtitle(from, to, client))]);
    sheet.appendRow([]);

    // الهيدر
    final headerRow = sheet.maxRows;
    sheet.appendRow([for (final h in _headers) TextCellValue(h)]);
    final headerStyle = CellStyle(
      bold: true,
      fontColorHex: ExcelColor.white,
      backgroundColorHex: ExcelColor.fromHexString('#1E3A8A'),
    );
    for (var i = 0; i < _headers.length; i++) {
      sheet
              .cell(
                CellIndex.indexByColumnRow(columnIndex: i, rowIndex: headerRow),
              )
              .cellStyle =
          headerStyle;
    }

    for (final r in rows) {
      sheet.appendRow([
        TextCellValue('#${r.billNumber}'),
        TextCellValue(_date(r.date)),
        TextCellValue(r.client),
        DoubleCellValue(r.net),
        DoubleCellValue(r.paid),
        DoubleCellValue(r.rest),
      ]);
    }

    // الإجماليات
    final totalRow = sheet.maxRows;
    sheet.appendRow([
      TextCellValue('Total'),
      TextCellValue(''),
      TextCellValue('${rows.length} invoices'),
      DoubleCellValue(totalNet),
      DoubleCellValue(totalPaid),
      DoubleCellValue(totalRest),
    ]);
    final boldStyle = CellStyle(bold: true);
    for (var i = 0; i < _headers.length; i++) {
      sheet
              .cell(
                CellIndex.indexByColumnRow(columnIndex: i, rowIndex: totalRow),
              )
              .cellStyle =
          boldStyle;
    }

    const widths = [14.0, 14.0, 28.0, 14.0, 14.0, 14.0];
    for (var i = 0; i < widths.length; i++) {
      sheet.setColumnWidth(i, widths[i]);
    }

    final bytes = excel.save();
    if (bytes == null) throw Exception('Could not build the Excel file');

    final result = await FilePicker.saveFile(
      dialogTitle: 'Save report',
      fileName: '${_fileName(from, to)}.xlsx',
      bytes: Uint8List.fromList(bytes),
    );
    return result?.path ?? '';

  }
}
