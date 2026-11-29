import 'package:injectable/injectable.dart';

import '../../data/model/units_model.dart';
import '../../data/repositories/units_repositories.dart';

@injectable
class UnitsUseCase {

  final UnitsRepositories unitsRepositories;
  UnitsUseCase({required this.unitsRepositories});
  Future<void> addUnit(UnitsModel unit){
    return unitsRepositories.addUnit(unit);
  }
  Future <List<UnitsModel>> getAllUnits(){
    return unitsRepositories.getAllUnits();
  }
  Future<void> removeUnit(String id) {
    return unitsRepositories.removeUnit(id);
  }
  Future <void> updateUnit(UnitsModel unit){
    return unitsRepositories.updateUnit(unit);
  }


}