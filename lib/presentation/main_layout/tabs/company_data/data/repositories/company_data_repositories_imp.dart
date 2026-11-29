import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/data_source/company_data_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/repositories/company_data_repositories.dart';
@LazySingleton(as: CompanyDataRepositories)
class CompanyDataRepositoriesImp implements CompanyDataRepositories {
  final CompanyDataRemoteDataSource remoteDataSource;
  CompanyDataRepositoriesImp({required this.remoteDataSource});

  @override
  Future<void> addCompany(CompanyModel company) {
    return remoteDataSource.addCompany(company);
  }

  @override
  Future<List<CompanyModel>> getAllCompanies() {
    return remoteDataSource.getAllCompanies();
  }

  @override
  Future<void> updateCompany(CompanyModel company) {
   return remoteDataSource.updateCompany(company);
  }

  @override
  Future<void> removeCompany(String id) {
    return remoteDataSource.removeCompany(id);
  }

}