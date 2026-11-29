
import 'package:injectable/injectable.dart';

import '../../data/model/types_model.dart';
import '../../data/repositories/types_repositories.dart';
@injectable
class TypesUseCase {
  final TypesRepositories typesRepositories;
  TypesUseCase({required this.typesRepositories});
  Future<void> addType(TypesModel type){
    return typesRepositories.addType(type);
  }
  Future <List<TypesModel>> getAllTypes(){
    return typesRepositories.getAllTypes();
  }
  Future<void> removeType(String id){
    return typesRepositories.removeType(id);
  }
  Future <void> updateType(TypesModel type){
    return typesRepositories.updateType(type);
  }
  Future<List<CompanyOption>> getCompanies() {
    return typesRepositories.getCompanies();
  }
}