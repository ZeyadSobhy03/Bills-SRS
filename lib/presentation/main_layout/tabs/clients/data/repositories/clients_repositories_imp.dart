

import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/repositories/clients_repositories.dart';

import '../data_source/clients_remote_data_source.dart';
import '../model/clients_model.dart';
@LazySingleton(as: ClientsRepositories)
class ClientsRepositoriesImp implements ClientsRepositories {
  final ClientsRemoteDataSource remoteDataSource;

  ClientsRepositoriesImp({required this.remoteDataSource});

  @override
  Future<void> addClient(ClientsModel client) {
    return remoteDataSource.addClient(client);
  }

  @override
  Future<List<ClientsModel>> getAllClients() {
    return remoteDataSource.getAllClients();
  }

  @override
  Future<void> removeClient(String id) {
    return remoteDataSource.removeClient(id);
  }

  @override
  Future<void> updateClient(ClientsModel client) {
    return remoteDataSource.updateClient(client);
  }
}