import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/repositories/company_data_repositories.dart';

import '../../data/model/company_model.dart';

@injectable
class CompanyDataUseCase {
  final CompanyDataRepositories companyDataRepositories;
  CompanyDataUseCase({required this.companyDataRepositories});
  Future<void> addCompany(CompanyModel company){
    return companyDataRepositories.addCompany(company);
  }

  Future<List<CompanyModel>> getAllCompanies(){
    return companyDataRepositories.getAllCompanies();
  }
  Future<void> removeCompany(String id){
    return companyDataRepositories.removeCompany(id);
  }
  Future<void> updateCompany(CompanyModel company){
    return companyDataRepositories.updateCompany(company);
  }
}