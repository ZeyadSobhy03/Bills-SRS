import 'package:material_ui/material_ui.dart';
import 'package:project/core/ex/double_extensions.dart';
import 'package:project/core/resources/style/style.dart';

class TimeLineRow extends StatelessWidget {
  const TimeLineRow({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.restAfter,
    required this.isLast,
  });

  static const _green = Color(0xFF0E7C56);
  static const _line = Color(0xFFE6E9F0);

  final IconData icon;
  final String title;
  final String date;
  final double restAfter;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final fullyPaid = restAfter <= 0.001;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _green.withValues(alpha: 0.12),
                  ),
                  child: Icon(icon, size: 18, color: _green),
                ),
                if (!isLast) Expanded(child: Container(width: 2, color: _line)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _green,
                          ),
                        ),
                      ),
                      Text(
                        date,
                        style: Style.regular13tableCell
                            .copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    fullyPaid
                        ? 'Invoice fully paid'
                        : 'Remaining after: ${restAfter.toFormattedString()}',
                    style: Style.regular13tableCell
                        .copyWith(color: fullyPaid ? _green : Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}