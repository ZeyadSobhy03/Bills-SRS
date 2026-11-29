

import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/units/data/repositories/units_repositories.dart';

import '../data_source/units_remote_data_source.dart';
import '../model/units_model.dart';
@LazySingleton(as: UnitsRepositories)
class UnitsRepositoriesImp implements UnitsRepositories {

  final UnitsRemoteDataSource remoteDataSource;
  UnitsRepositoriesImp({required this.remoteDataSource});

  @override
  Future<void> addUnit(UnitsModel unit) {
    return remoteDataSource.addUnit(unit);
  }

  @override
  Future<List<UnitsModel>> getAllUnits() {
    return remoteDataSource.getAllUnits();
  }

  @override
  Future<void> removeUnit(String id) {
    return remoteDataSource.removeUnit(id);
  }

  @override
  Future<void> updateUnit(UnitsModel unit) {
    return remoteDataSource.updateUnit(unit);
  }
}