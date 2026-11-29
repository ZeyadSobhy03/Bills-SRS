import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/items/data/repositories/items_repositories.dart';

import '../../../company_data/data/model/company_model.dart';
import '../../../types/data/model/types_model.dart';
import '../../../units/data/model/units_model.dart';
import '../../data/model/items_model.dart';

@injectable
class ItemUseCase {
  final ItemsRepositories itemsRepositories;

  ItemUseCase({required this.itemsRepositories});

  Future<void> addItem(ItemsModel item) {
    return itemsRepositories.addItem(item);
  }

  Future<List<ItemsModel>> getAllItems() {
    return itemsRepositories.getAllItems();
  }

  Future<void> removeItem(String id) {
    return itemsRepositories.removeItem(id);
  }

  Future<void> updateItem(ItemsModel item) {
    return itemsRepositories.updateItem(item);
  }

  Future<List<CompanyModel>> getAllCompanies() {
    return itemsRepositories.getAllCompanies();
  }

  Future<List<TypesModel>> getAllTypes() {
    return itemsRepositories.getAllTypes();
  }

  Future<List<UnitsModel>> getAllUnits() {
    return itemsRepositories.getAllUnits();
  }
}
