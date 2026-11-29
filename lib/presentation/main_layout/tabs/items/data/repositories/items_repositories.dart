import '../../../company_data/data/model/company_model.dart';
import '../../../types/data/model/types_model.dart';
import '../../../units/data/model/units_model.dart';
import '../model/items_model.dart';

abstract class ItemsRepositories {
  Future<void> addItem(ItemsModel item);

  Future<List<ItemsModel>> getAllItems();

  Future<void> removeItem(String id);

  Future<void> updateItem(ItemsModel item);

  Future<List<CompanyModel>> getAllCompanies();

  Future<List<TypesModel>> getAllTypes();

  Future<List<UnitsModel>> getAllUnits();
}