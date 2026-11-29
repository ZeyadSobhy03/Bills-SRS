import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/data/model/sales_report_row.dart';
import 'package:project/presentation/main_layout/tabs/sales_report/domain/use_case/sales_report_use_case.dart';

@injectable
class SalesReportCubit extends Cubit<SalesReportState> {
  final SalesReportUseCase useCase;

  SalesReportCubit({required this.useCase})
      : super(SalesReportState(
    from: DateTime(DateTime.now().year, DateTime.now().month, 1),
    to: DateTime.now(),
  ));

  Future<void> init() => load();

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    try {
      final rows = await useCase.getSalesReport(state.from, state.to);
      emit(state.copyWith(loading: false, rows: rows));
    } catch (e) {
      emit(state.copyWith(
        loading: false,
        error: e is AppException ? e.message : e.toString(),
      ));
    }
  }

  Future<void> setFrom(DateTime d) async {
    emit(state.copyWith(from: d));
    await load();
  }

  Future<void> setTo(DateTime d) async {
    emit(state.copyWith(to: d));
    await load();
  }

  void setClient(String? name) =>
      emit(state.copyWith(client: name, clearClient: name == null));

  Future<void> clearFilters() async {
    final now = DateTime.now();
    emit(state.copyWith(
      from: DateTime(now.year, now.month, 1),
      to: now,
      clearClient: true,
    ));
    await load();
  }
}

class SalesReportState {
  final bool loading;
  final String? error;
  final List<SalesReportRow> rows;
  final DateTime from;
  final DateTime to;
  final String? client;

  const SalesReportState({
    required this.from,
    required this.to,
    this.loading = false,
    this.error,
    this.rows = const [],
    this.client,
  });

  List<String> get clientNames =>
      rows.map((r) => r.client).toSet().toList()..sort();

  List<SalesReportRow> get filtered =>
      client == null ? rows : rows.where((r) => r.client == client).toList();

  double get totalNet => filtered.fold(0.0, (s, r) => s + r.net);
  double get totalPaid => filtered.fold(0.0, (s, r) => s + r.paid);
  double get totalRest => totalNet - totalPaid;

  SalesReportState copyWith({
    bool? loading,
    String? error,
    List<SalesReportRow>? rows,
    DateTime? from,
    DateTime? to,
    String? client,
    bool clearClient = false,
  }) =>
      SalesReportState(
        loading: loading ?? this.loading,
        error: error, // one-shot
        rows: rows ?? this.rows,
        from: from ?? this.from,
        to: to ?? this.to,
        client: clearClient ? null : (client ?? this.client),
      );
}