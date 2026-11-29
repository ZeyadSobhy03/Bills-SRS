import '../model/types_model.dart';

abstract class TypesRepositories {
  Future<void> addType(TypesModel type);
  Future <List<TypesModel>> getAllTypes();
  Future<void> removeType(String id);
  Future <void> updateType(TypesModel type);
  Future<List<CompanyOption>> getCompanies();
}