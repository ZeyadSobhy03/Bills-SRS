
import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/types/data/data_source/types_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:project/presentation/main_layout/tabs/types/data/repositories/types_repositories.dart';
@LazySingleton(as: TypesRepositories)
class TypesRepositoriesImp implements TypesRepositories {
  final TypesRemoteDataSource remoteDataSource;
  TypesRepositoriesImp({required this.remoteDataSource});

  @override
  Future<void> addType(TypesModel type) {
    return remoteDataSource.addType(type);
  }

  @override
  Future<List<TypesModel>> getAllTypes() {
    return remoteDataSource.getAllTypes();
  }

  @override
  Future<void> removeType(String id) {
    return remoteDataSource.removeType(id);
  }

  @override
  Future<void> updateType(TypesModel type) {
    return remoteDataSource.updateType(type);
  }

  @override
  Future<List<CompanyOption>> getCompanies() {
    return remoteDataSource.getCompanies();
  }

}