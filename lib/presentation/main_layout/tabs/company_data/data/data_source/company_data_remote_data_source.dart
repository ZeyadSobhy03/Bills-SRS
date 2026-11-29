import '../model/company_model.dart';

abstract class CompanyDataRemoteDataSource {
  Future<void> addCompany(CompanyModel company);

  Future<List<CompanyModel>> getAllCompanies();
  Future<void> removeCompany(String id);
  Future<void> updateCompany(CompanyModel company);
}
