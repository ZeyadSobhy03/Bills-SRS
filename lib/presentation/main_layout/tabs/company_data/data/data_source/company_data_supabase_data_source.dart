import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/data_source/company_data_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: CompanyDataRemoteDataSource)
class CompanyDataSupabaseDataSource implements CompanyDataRemoteDataSource {
  final supabase = Supabase.instance.client;

  static const String tableName = 'companies';

  @override
  Future<void> addCompany(CompanyModel company) async {
    try {
      await supabase.from(tableName).insert(company.toJson());
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<CompanyModel>> getAllCompanies() async {
    try {
      final response = await supabase
          .from(tableName)
          .select()
          .order('id', ascending: true);


      debugPrint('getAllCompanies response: $response');

      return (response as List)
          .map((e) => CompanyModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> updateCompany(CompanyModel company) async {
    if (company.id == null) {
      throw AppException('Company ID cannot be null for update operation');
    }
    try {
      await supabase
          .from(tableName)
          .update(company.toJson())
          .eq('id', company.id!);
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> removeCompany(String id) async{
    try {
      if(id.isEmpty){
        throw AppException('Company ID cannot be empty for remove operation');
      }
      await supabase.from(tableName).delete().eq('id', id);
    } catch (e) {
      throw AppException.from(e);
    }
  }
}