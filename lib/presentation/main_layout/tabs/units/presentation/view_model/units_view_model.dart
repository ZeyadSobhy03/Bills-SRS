import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:project/presentation/main_layout/tabs/units/domain/use_case/units_use_case.dart';

@injectable
class UnitsCubit extends Cubit<UnitsState> {
  final UnitsUseCase unitsUseCase;

  UnitsCubit({required this.unitsUseCase}) : super(UnitsInitial());

  Future<void> getAllUnits() async {
    emit(UnitsLoading());
    try {
      final units = await unitsUseCase.getAllUnits();
      emit(UnitsLoaded(units));
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> addUnit(UnitsModel unit) async {
    emit(UnitsSaving());
    try {
      await unitsUseCase.addUnit(unit);
      emit(UnitAdded());
      await _reload();
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> updateUnit(UnitsModel unit) async {
    emit(UnitsSaving());
    try {
      await unitsUseCase.updateUnit(unit);
      emit(UnitUpdated());
      await _reload();
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> removeUnit(String id) async {
    try {
      await unitsUseCase.removeUnit(id);
      await _reload();
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> _reload() async {
    try {
      final units = await unitsUseCase.getAllUnits();
      emit(UnitsLoaded(units));
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }
}

sealed class UnitsState {}

class UnitsInitial extends UnitsState {}

class UnitsLoading extends UnitsState {}

class UnitsSaving extends UnitsState {}

class UnitsLoaded extends UnitsState {
  final List<UnitsModel> units;
  UnitsLoaded(this.units);
}

class UnitAdded extends UnitsState {}

class UnitUpdated extends UnitsState {}

class UnitsError extends UnitsState {
  final String message;
  UnitsError(this.message);
}