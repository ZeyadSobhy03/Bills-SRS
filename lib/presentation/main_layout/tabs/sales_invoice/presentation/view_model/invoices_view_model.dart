import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';

import '../../../clients/data/model/clients_model.dart';
import '../../data/model/item_model.dart';
import '../../domain/use_case/invoices_use_case.dart';

class InvoiceDraft {
  final InvoiceModel? editing;
  final DateTime? billDate;
  final ClientsModel? client;
  final InvoiceItem? item;
  final List<InvoiceLine> lines;
  final String billNumber, sellPrice, quantity, itemDiscount;
  final String percent, value, paid;

  const InvoiceDraft({
    required this.editing,
    required this.billDate,
    required this.client,
    required this.item,
    required this.lines,
    required this.billNumber,
    required this.sellPrice,
    required this.quantity,
    required this.itemDiscount,
    required this.percent,
    required this.value,
    required this.paid,
  });
}

@injectable
class InvoicesCubit extends Cubit<InvoicesState> {
  final InvoicesUseCase useCase;
  InvoicesCubit({required this.useCase}) : super(const InvoicesState());

  InvoiceModel? _pendingEdit;

  void requestEdit(InvoiceModel inv) => _pendingEdit = inv;

  InvoiceModel? takePendingEdit() {
    final inv = _pendingEdit;
    _pendingEdit = null;
    return inv;
  }
  String _msg(Object e) => e is AppException ? e.message : e.toString();

  Future<void> init() async {
    emit(state.copyWith(loading: true));
    try {
      final clients = await useCase.getAllClients();
      final items = await useCase.getAllItems();
      final invoices = await useCase.getAllInvoices();
      emit(state.copyWith(
        loading: false,
        clients: clients,
        items: items,
        invoices: invoices,
      ));
    } catch (e) {
      emit(state.copyWith(loading: false, error: _msg(e)));
    }
  }
  InvoiceDraft? draft;

  void saveDraft(InvoiceDraft? d) => draft = d;
  void clearDraft() => draft = null;
  Future<void> save(InvoiceModel invoice) async {
    if (state.saving) return;
    emit(state.copyWith(saving: true));
    try {
      final number = await useCase.addInvoice(invoice);
      final invoices = await useCase.getAllInvoices();
      emit(state.copyWith(
        saving: false,
        savedNumber: number,
        message: 'Invoice #$number saved',
        invoices: invoices,
      ));
    } catch (e) {
      emit(state.copyWith(saving: false, error: _msg(e)));
    }
  }

  Future<void> update(InvoiceModel invoice) async {
    if (state.saving) return;
    emit(state.copyWith(saving: true));
    try {
      final number = await useCase.updateInvoice(invoice);
      final invoices = await useCase.getAllInvoices();
      emit(state.copyWith(
        saving: false,
        savedNumber: number,
        message: 'Invoice #$number updated',
        invoices: invoices,
      ));
    } catch (e) {
      emit(state.copyWith(saving: false, error: _msg(e)));
    }
  }

  Future<void> delete(String id) async {
    try {
      await useCase.deleteInvoice(id);
      final invoices = await useCase.getAllInvoices();
      emit(state.copyWith(message: 'Invoice deleted', invoices: invoices));
    } catch (e) {
      emit(state.copyWith(error: _msg(e)));
    }
  }
  Future<void> refreshInvoices() async {
    try {
      final invoices = await useCase.getAllInvoices();
      emit(state.copyWith(invoices: invoices));
    } catch (e) {
      emit(state.copyWith(error: _msg(e)));
    }
  }

  Future<List<InvoiceLine>> getLines(String invoiceId) async {
    try {
      return await useCase.getInvoiceLines(invoiceId);
    } catch (e) {
      emit(state.copyWith(error: _msg(e)));
      return [];
    }
  }
}

class InvoicesState {
  final bool loading;
  final bool saving;
  final List<ClientsModel> clients;
  final List<InvoiceItem> items;
  final List<InvoiceModel> invoices;
  final int? savedNumber;
  final String? message;
  final String? error;

  const InvoicesState({
    this.loading = false,
    this.saving = false,
    this.clients = const [],
    this.items = const [],
    this.invoices = const [],
    this.savedNumber,
    this.message,
    this.error,
  });

  InvoicesState copyWith({
    bool? loading,
    bool? saving,
    List<ClientsModel>? clients,
    List<InvoiceItem>? items,
    List<InvoiceModel>? invoices,
    int? savedNumber,
    String? message,
    String? error,
  }) =>
      InvoicesState(
        loading: loading ?? this.loading,
        saving: saving ?? this.saving,
        clients: clients ?? this.clients,
        items: items ?? this.items,
        invoices: invoices ?? this.invoices,
        savedNumber: savedNumber,
        message: message,
        error: error,
      );
}