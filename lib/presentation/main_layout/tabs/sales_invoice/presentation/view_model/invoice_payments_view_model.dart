import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/sales_invoice/domain/use_case/invoice_payments/invoice_payments_remote_use_case.dart';

import '../../data/model/invoice_payments/invoice_payment_model.dart';

@injectable
class InvoicePaymentsCubit extends Cubit<InvoicePaymentsState> {
  final InvoicePaymentsRemoteUseCase useCase;

  InvoicePaymentsCubit({required this.useCase})
      : super(const InvoicePaymentsState());

  String _msg(Object e) => e is AppException ? e.message : e.toString();

  Future<bool> payInvoice({
    required String invoiceId,
    required double amount,
    DateTime? date,
    String? note,
  }) async {
    if (state.saving) return false;
    emit(state.copyWith(saving: true));
    try {
      final newRest = await useCase.payInvoice(
        invoiceId: invoiceId,
        amount: amount,
        date: date,
        note: note,
      );
      emit(state.copyWith(
        saving: false,
        newRest: newRest,
        message: 'Payment saved',
      ));
      return true;
    } catch (e) {
      emit(state.copyWith(saving: false, error: _msg(e)));
      return false;
    }
  }

  Future<void> loadPayments(String invoiceId, {bool silent = false}) async {
    emit(state.copyWith(
      loading: !silent,
      payments: silent ? state.payments : const [],
    ));
    try {
      final payments = await useCase.getPayments(invoiceId);
      emit(state.copyWith(loading: false, payments: payments));
    } catch (e) {
      emit(state.copyWith(loading: false, error: _msg(e)));
    }
  }}

class InvoicePaymentsState {
  final bool loading;
  final bool saving;
  final List<InvoicePaymentModel> payments;
  final double? newRest;
  final String? message;
  final String? error;

  const InvoicePaymentsState({
    this.loading = false,
    this.saving = false,
    this.payments = const [],
    this.newRest,
    this.message,
    this.error,
  });

  InvoicePaymentsState copyWith({
    bool? loading,
    bool? saving,
    List<InvoicePaymentModel>? payments,
    double? newRest,
    String? message,
    String? error,
  }) =>
      InvoicePaymentsState(
        loading: loading ?? this.loading,
        saving: saving ?? this.saving,
        payments: payments ?? this.payments,
        newRest: newRest,
        message: message,
        error: error,
      );
}