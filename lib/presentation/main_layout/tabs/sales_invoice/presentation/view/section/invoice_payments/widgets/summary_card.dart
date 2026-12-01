import 'package:material_ui/material_ui.dart';

import '../../../../../../../../../core/ex/date_time_extensions.dart';
import '../../../../../../../../../core/ex/double_extensions.dart';
import '../../../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../../../core/resources/style/style.dart';
import '../../../../../data/model/item_model.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.inv});
  final InvoiceModel inv;

  static const _green = Color(0xFF0E7C56);

  @override
  Widget build(BuildContext context) {
    final paid = inv.rest <= 0;
    final color = paid ? _green : ColorManger.red;
    final progress =
    inv.net <= 0 ? 1.0 : (inv.paidUp / inv.net).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6E9F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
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
                    Text(inv.clientName ?? '',
                        style: Style.bold12tableHeader.copyWith(fontSize: 16)),
                    const SizedBox(height: 2),
                    Text(inv.billDate.toFormattedDate(),
                        style: Style.regular13tableCell
                            .copyWith(color: Colors.grey)),
                  ],
                ),
              ),
              _StatusBadge(paid: paid, color: color),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: progress),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (_, v, _) => LinearProgressIndicator(
                value: v,
                minHeight: 10,
                color: _green,
                backgroundColor: ColorManger.red.withValues(alpha: 0.15),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text('${(progress * 100).toStringAsFixed(0)}% paid',
              style: Style.regular13tableCell.copyWith(color: Colors.grey)),
          const SizedBox(height: 16),
          Row(
            children: [
              _Stat('Net', inv.net.toFormattedString()),
              _Stat('Paid', inv.paidUp.toFormattedString(), color: _green),
              _Stat('Rest', inv.rest.toFormattedString(), color: color),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.paid, required this.color});
  final bool paid;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        paid ? 'Paid' : 'Unpaid',
        style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, {this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(),
              style: Style.bold12tableHeader
                  .copyWith(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}