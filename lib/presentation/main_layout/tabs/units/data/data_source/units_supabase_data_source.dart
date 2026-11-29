

import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/units/data/data_source/units_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as:  UnitsRemoteDataSource)
class UnitsSupabaseDataSource implements UnitsRemoteDataSource {

  final supabase= Supabase.instance.client;
  static const String tableName = 'units';

  @override
  Future<void> addUnit(UnitsModel unit) async{
    try{
      await supabase.from(tableName).insert(unit.toJson());
    }
    catch(e){
      throw AppException.from(e);
    }
  }

  @override
  Future<List<UnitsModel>> getAllUnits() async{
    try{
      final response =await supabase.from(tableName).select().order('id', ascending: true);
      return (response as List).map((e) => UnitsModel.fromJson(e as Map<String, dynamic>)).toList();
    }
    catch (e){
      throw AppException.from(e);
    }
  }

  @override
  Future<void> removeUnit(String id) async{
    try{
      if(id.isEmpty){
        throw AppException('Unit id cannot be empty');
      }
      await supabase.from(tableName).delete().eq('id', id);
    }
    catch(e){
      throw AppException.from(e);
    }
  }

  @override
  Future<void> updateUnit(UnitsModel unit)async {
    try{
      if(unit.id==null){
        throw AppException('Cannot update a unit without an id');
      }
      await supabase.from(tableName).update(unit.toJson()).eq('id', unit.id!);
    }
    catch(e){
      throw AppException.from(e);
    }
  }

}