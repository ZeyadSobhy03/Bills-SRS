import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/data_source/items_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: ItemsRemoteDataSource)
class ItemsSupabaseDataSource implements ItemsRemoteDataSource {
  final supabase = Supabase.instance.client;
  static const String itemTableName = 'items';
  static const String typesTableName = 'types';
  static const String companyTableName = 'companies';
  static const String unitsTableName = 'units';

  @override
  Future<void> addItem(ItemsModel item) async {
    try {
      await supabase.from(itemTableName).insert(item.toJson());
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<CompanyModel>> getAllCompanies() async {
    try {
      final response = await supabase
          .from(companyTableName)
          .select()
          .order('id', ascending: true);
      return (response as List)
          .map((e) => CompanyModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<ItemsModel>> getAllItems() async {
    try {
      final response = await supabase
          .from(itemTableName)
          .select('*, companies(name), types(name), units(name)')
          .order('id', ascending: true);
      debugPrint('Response from getAllItems: $response');
      return (response as List)
          .map((e) => ItemsModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<TypesModel>> getAllTypes() async {
    try {
      final response = await supabase
          .from(typesTableName)
          .select()
          .order('id', ascending: true);
      debugPrint('Types response: $response');
      return (response as List)
          .map((e) => TypesModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<UnitsModel>> getAllUnits() async {
    try {
      final response = await supabase
          .from(unitsTableName)
          .select()
          .order('id', ascending: true);
      return (response as List)
          .map((e) => UnitsModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> removeItem(String id) async {
    try {
      if(id.isEmpty) {
        throw AppException('Item ID cannot be empty');
      }
      await supabase.from(itemTableName).delete().eq('id', id);
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> updateItem(ItemsModel item) async {
    try {
      if (item.id == null) {
        throw AppException('Item ID cannot be null for update');
      }
      await supabase
          .from(itemTableName)
          .update(item.toJson())
          .eq('id', item.id!);
    } catch (e) {
      throw AppException.from(e);
    }
  }
}
