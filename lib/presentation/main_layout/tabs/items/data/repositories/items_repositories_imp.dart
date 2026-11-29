import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/company_data/data/model/company_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/data/repositories/items_repositories.dart';
import 'package:project/presentation/main_layout/tabs/types/data/model/types_model.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';

import '../data_source/items_remote_data_source.dart';

@LazySingleton(as: ItemsRepositories)
class ItemsRepositoriesImp implements ItemsRepositories {
  final ItemsRemoteDataSource remoteDataSource;

  ItemsRepositoriesImp({required this.remoteDataSource});

  @override
  Future<void> addItem(ItemsModel item) {
    return remoteDataSource.addItem(item);
  }

  @override
  Future<List<CompanyModel>> getAllCompanies() {
    return remoteDataSource.getAllCompanies();
  }

  @override
  Future<List<ItemsModel>> getAllItems() {
    return remoteDataSource.getAllItems();
  }

  @override
  Future<List<TypesModel>> getAllTypes() {
    return remoteDataSource.getAllTypes();
  }

  @override
  Future<List<UnitsModel>> getAllUnits() {
    return remoteDataSource.getAllUnits();
  }

  @override
  Future<void> removeItem(String id) {
    return remoteDataSource.removeItem(id);
  }

  @override
  Future<void> updateItem(ItemsModel item) {
    return remoteDataSource.updateItem(item);
  }
}
