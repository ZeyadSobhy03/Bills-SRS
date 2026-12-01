import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../model/invoice_payments/invoice_payment_model.dart';
import 'invoice_payments_remote_data_source.dart';



@LazySingleton(as: InvoicePaymentsRemoteDataSource)
class InvoicePaymentsSupabaseDataSource
    implements InvoicePaymentsRemoteDataSource {
  final supabase = Supabase.instance.client;

  static const String paymentsTable = 'invoice_payments';

  @override
  Future<double> payInvoice({
    required String invoiceId,
    required double amount,
    DateTime? date,
    String? note,
  }) async {
    if (invoiceId.isEmpty) {
      throw AppException('Invoice ID cannot be empty');
    }
    if (amount <= 0) {
      throw AppException('Payment amount must be greater than zero');
    }
    try {
      final res = await supabase.rpc(
        'pay_invoice',
        params: {
          'p_invoice_id': invoiceId,
          'p_amount': amount,
          'p_date': (date ?? DateTime.now()).toIso8601String().split('T').first,
          'p_note': note,
        },
      );
      return (res as num).toDouble();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<InvoicePaymentModel>> getPayments(String invoiceId) async {
    try {
      final response = await supabase
          .from(paymentsTable)
          .select()
          .eq('invoice_id', invoiceId)
          .order('payment_date', ascending: false)
          .order('created_at', ascending: false);

      debugPrint('getPayments response: $response');

      return (response as List)
          .map((e) => InvoicePaymentModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }
}