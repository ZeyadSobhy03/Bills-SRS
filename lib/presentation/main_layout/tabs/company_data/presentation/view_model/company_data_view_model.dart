import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/company_data/domain/use_case/company_data_use_case.dart';

import '../../data/model/company_model.dart';

enum CompanyDataStatus {
  initial,
  loading,
  loaded,
  saving,
  added,
  updated,
  removed,
  error,
}

class CompanyDataState {
  final CompanyDataStatus status;
  final List<CompanyModel> companies;
  final String? error;

  const CompanyDataState({
    this.status = CompanyDataStatus.initial,
    this.companies = const [],
    this.error,
  });

  bool get isFirstLoad =>
      status == CompanyDataStatus.loading && companies.isEmpty;

  CompanyDataState copyWith({
    CompanyDataStatus? status,
    List<CompanyModel>? companies,
    String? error,
  }) {
    return CompanyDataState(
      status: status ?? this.status,
      companies: companies ?? this.companies,
      error: error, // one-shot: بيرجع null مع أي emit جديد
    );
  }
}

@injectable
class CompanyDataCubit extends Cubit<CompanyDataState> {
  final CompanyDataUseCase companyDataUseCase;

  CompanyDataCubit({required this.companyDataUseCase})
      : super(const CompanyDataState());

  String _msg(Object e) => e is AppException ? e.message : e.toString();

  Future<void> getAllCompanies() async {
    emit(state.copyWith(status: CompanyDataStatus.loading));
    try {
      final companies = await companyDataUseCase.getAllCompanies();
      emit(state.copyWith(
        status: CompanyDataStatus.loaded,
        companies: companies,
      ));
    } catch (e) {
      emit(state.copyWith(status: CompanyDataStatus.error, error: _msg(e)));
    }
  }

  Future<void> addCompany(CompanyModel company) async {
    if (state.status == CompanyDataStatus.saving) return;
    emit(state.copyWith(status: CompanyDataStatus.saving));
    try {
      await companyDataUseCase.addCompany(company);
      final companies = await companyDataUseCase.getAllCompanies();
      emit(state.copyWith(
        status: CompanyDataStatus.added,
        companies: companies,
      ));
    } catch (e) {
      emit(state.copyWith(status: CompanyDataStatus.error, error: _msg(e)));
    }
  }

  Future<void> updateCompany(CompanyModel company) async {
    if (state.status == CompanyDataStatus.saving) return;
    emit(state.copyWith(status: CompanyDataStatus.saving));
    try {
      await companyDataUseCase.updateCompany(company);
      final companies = await companyDataUseCase.getAllCompanies();
      emit(state.copyWith(
        status: CompanyDataStatus.updated,
        companies: companies,
      ));
    } catch (e) {
      emit(state.copyWith(status: CompanyDataStatus.error, error: _msg(e)));
    }
  }

  Future<void> removeCompany(String id) async {
    try {
      await companyDataUseCase.removeCompany(id);
      final companies = await companyDataUseCase.getAllCompanies();
      emit(state.copyWith(
        status: CompanyDataStatus.removed,
        companies: companies,
      ));
    } catch (e) {
      emit(state.copyWith(status: CompanyDataStatus.error, error: _msg(e)));
    }
  }
}