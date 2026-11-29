import '../model/units_model.dart';

abstract class UnitsRemoteDataSource {
  Future<void> addUnit(UnitsModel unit);
  Future<List<UnitsModel>> getAllUnits();
  Future<void> removeUnit(String id);
  Future<void> updateUnit(UnitsModel unit);
}