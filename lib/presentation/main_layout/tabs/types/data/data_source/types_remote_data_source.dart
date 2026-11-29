import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';

abstract class TypesRemoteDataSource {

  Future<void> addType(TypesModel type);
  Future <List<TypesModel>> getAllTypes();
  Future<void> removeType(String id);
  Future <void> updateType(TypesModel type);
  Future<List<CompanyOption>> getCompanies();
}