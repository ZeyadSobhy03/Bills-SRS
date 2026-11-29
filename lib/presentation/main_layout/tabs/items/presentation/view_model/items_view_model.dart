import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/domain/use_case/item_use_case.dart';

import '../../../types/data/model/types_model.dart';
import '../../../units/data/model/units_model.dart';

enum ItemsStatus {
  initial,
  loading,
  saving,
  loaded,
  added,
  updated,
  removed,
  error,
}

class ItemsState {
  final ItemsStatus status;
  final List<ItemsModel> items;
  final List<CompanyModel> companies;
  final List<TypesModel> types;
  final List<UnitsModel> units;
  final String? error;

  const ItemsState({
    this.status = ItemsStatus.initial,
    this.items = const [],
    this.companies = const [],
    this.types = const [],
    this.units = const [],
    this.error,
  });

  ItemsState copyWith({
    ItemsStatus? status,
    List<ItemsModel>? items,
    List<CompanyModel>? companies,
    List<TypesModel>? types,
    List<UnitsModel>? units,
    String? error,
  }) {
    return ItemsState(
      status: status ?? this.status,
      items: items ?? this.items,
      companies: companies ?? this.companies,
      types: types ?? this.types,
      units: units ?? this.units,
      error: error,
    );
  }
}

@injectable
class ItemsCubit extends Cubit<ItemsState> {
  final ItemUseCase itemUseCase;

  ItemsCubit({required this.itemUseCase}) : super(const ItemsState());

  Future<void> init() async {
    emit(state.copyWith(status: ItemsStatus.loading));
    try {
      final items = await itemUseCase.getAllItems();
      final companies = await itemUseCase.getAllCompanies();
      final types = await itemUseCase.getAllTypes();
      final units = await itemUseCase.getAllUnits();

      emit(state.copyWith(
        status: ItemsStatus.loaded,
        items: items,
        companies: companies,
        types: types,
        units: units,
      ));
    } catch (e) {
      emit(state.copyWith(status: ItemsStatus.error, error: e.toString()));
    }
  }

  Future<void> addItem(ItemsModel item) async {
    emit(state.copyWith(status: ItemsStatus.saving));
    try {
      await itemUseCase.addItem(item);
      final items = await itemUseCase.getAllItems();
      emit(state.copyWith(status: ItemsStatus.added, items: items));
    } catch (e) {
      emit(state.copyWith(status: ItemsStatus.error, error: e.toString()));
    }
  }

  Future<void> updateItem(ItemsModel item) async {
    emit(state.copyWith(status: ItemsStatus.saving));
    try {
      await itemUseCase.updateItem(item);
      final items = await itemUseCase.getAllItems();
      emit(state.copyWith(status: ItemsStatus.updated, items: items));
    } catch (e) {
      emit(state.copyWith(status: ItemsStatus.error, error: e.toString()));
    }
  }

  Future<void> removeItem(String id) async {
    try {
      await itemUseCase.removeItem(id);
      final items = await itemUseCase.getAllItems();
      emit(state.copyWith(status: ItemsStatus.removed, items: items));
    } catch (e) {
      emit(state.copyWith(status: ItemsStatus.error, error: e.toString()));
    }
  }
}