import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/error/friendly_error.dart';
import '../../data/model/types_model.dart';
import '../../domain/use_case/types_use_case.dart';

@injectable
class TypesCubit extends Cubit<TypesState> {
  final TypesUseCase typesUseCase;
  TypesCubit({required this.typesUseCase}) : super(const TypesState());

  static const _unique = 'TYPE NAME has already existed before';

  Future<void> init() async {
    emit(state.copyWith(loading: true));
    try {
      final (types, companies) =
      await (typesUseCase.getAllTypes(), typesUseCase.getCompanies()).wait;
      emit(state.copyWith(loading: false, types: types, companies: companies));
    } catch (e) {
      emit(state.copyWith(loading: false, error: friendlyError(e, uniqueMsg: _unique)));
    }
  }

  Future<void> save(TypesModel type) async {
    emit(state.copyWith(saving: true));
    try {
      if (type.id == null) {
        await typesUseCase.addType(type);
      } else {
        await typesUseCase.updateType(type);
      }
      final types = await typesUseCase.getAllTypes();
      emit(state.copyWith(
        saving: false,
        types: types,
        saved: true,
        message: type.id == null ? 'Type added' : 'Type updated',
      ));
    } catch (e) {
      emit(state.copyWith(saving: false, error: friendlyError(e, uniqueMsg: _unique)));
    }
  }

  Future<void> removeType(String id) async {
    try {
      await typesUseCase.removeType(id);
      final types = await typesUseCase.getAllTypes();
      emit(state.copyWith(types: types, message: 'Type deleted'));
    } catch (e) {
      emit(state.copyWith(error: friendlyError(e, uniqueMsg: _unique)));
    }
  }
}

class TypesState {
  final bool loading;
  final bool saving;
  final List<TypesModel> types;
  final List<CompanyOption> companies;
  // الثلاثة دول one-shot: بيترجعوا فاضيين مع أي emit جديد
  final bool saved;
  final String? message;
  final String? error;

  const TypesState({
    this.loading = false,
    this.saving = false,
    this.types = const [],
    this.companies = const [],
    this.saved = false,
    this.message,
    this.error,
  });

  TypesState copyWith({
    bool? loading,
    bool? saving,
    List<TypesModel>? types,
    List<CompanyOption>? companies,
    bool saved = false,
    String? message,
    String? error,
  }) =>
      TypesState(
        loading: loading ?? this.loading,
        saving: saving ?? this.saving,
        types: types ?? this.types,
        companies: companies ?? this.companies,
        saved: saved,
        message: message,
        error: error,
      );
}