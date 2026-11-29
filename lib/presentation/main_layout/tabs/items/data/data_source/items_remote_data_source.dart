import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';

abstract class ItemsRemoteDataSource {
  Future<void> addItem(ItemsModel item);

  Future<List<ItemsModel>> getAllItems();

  Future<void> removeItem(String id);

  Future<void> updateItem(ItemsModel item);

  Future<List<CompanyModel>> getAllCompanies();

  Future<List<TypesModel>> getAllTypes();

  Future<List<UnitsModel>> getAllUnits();
}
