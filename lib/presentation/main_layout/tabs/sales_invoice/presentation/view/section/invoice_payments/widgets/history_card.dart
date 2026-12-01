import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../../../core/resources/style/style.dart';
import '../../../../../../../../../core/resources/widgets/app_lottie.dart';
import '../../../../../data/model/item_model.dart';
import '../../../../view_model/invoice_payments_view_model.dart';
import 'payment_tile.dart';
import 'initial_tile.dart';

class HistoryCard extends StatelessWidget {
  const HistoryCard({super.key, required this.inv});

  final InvoiceModel inv;

  @override
  Widget build(BuildContext context) {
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
      child: BlocBuilder<InvoicePaymentsCubit, InvoicePaymentsState>(
        buildWhen: (p, c) => p.payments != c.payments || p.loading != c.loading,
        builder: (context, state) {
          final payments = state.payments; // الأحدث أولاً
          final sum = payments.fold<double>(0, (a, p) => a + p.amount);
          final initial = (inv.paidUp - sum) > 0.001 ? inv.paidUp - sum : 0.0;

          final rests = <double>[];
          var running = inv.net - initial;
          for (final p in payments.reversed) {
            running -= p.amount;
            rests.add(running);
          }
          final restsDesc = rests.reversed.toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(count: payments.length + (initial > 0 ? 1 : 0)),
              const SizedBox(height: 14),
              if (state.loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (payments.isEmpty && initial <= 0)
                const _EmptyState()
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: payments.length + (initial > 0 ? 1 : 0),
                  itemBuilder: (context, i) {
                    if (i < payments.length) {
                      return PaymentTile(
                        p: payments[i],
                        restAfter: restsDesc[i],
                        isLast: initial <= 0 && i == payments.length - 1,
                      );
                    }
                    return InitialTile(
                      inv: inv,
                      amount: initial,
                      restAfter: inv.net - initial,
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Payment History',
          style: Style.bold12tableHeader.copyWith(fontSize: 15),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: ColorManger.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: ColorManger.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Center(
        child: AppLottie(
          asset: LottieManger.noItemInBox,
          size: 120,
          repeat: false,
          fallback: Text(
            'No payments yet',
            style: Style.semiBold14section.copyWith(
              color: ColorManger.primary,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}
