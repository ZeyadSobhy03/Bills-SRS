import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/types/data/data_source/types_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: TypesRemoteDataSource)
class TypesSupabaseDataSource implements TypesRemoteDataSource {
  final supabase = Supabase.instance.client;

  @override
  Future<void> addType(TypesModel type) async {
    await supabase.from('types').insert(type.toJson());
  }

  @override
  Future<List<TypesModel>> getAllTypes() async {
    final data = await supabase
        .from('types')
        .select('id, company_id, name, notes, companies(name)')
        .order('name');
    return data.map<TypesModel>(TypesModel.fromJson).toList();
  }

  @override
  Future<void> updateType(TypesModel type) async {
    await supabase.from('types').update(type.toJson()).eq('id', type.id!);
  }

  @override
  Future<void> removeType(String id) async {
    await supabase.from('types').delete().eq('id', id);
  }

  @override
  Future<List<CompanyOption>> getCompanies() async {
    try {
      final data = await supabase
          .from('companies')
          .select('id, name')
          .order('name');


      debugPrint('Companies data: $data'); // Debug print to check the data
      return data
          .map<CompanyOption>((json) => CompanyOption.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get companies: $e');
    }
  }
}
