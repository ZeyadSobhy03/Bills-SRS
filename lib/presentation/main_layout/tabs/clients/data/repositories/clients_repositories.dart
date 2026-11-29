import '../model/clients_model.dart';

abstract class ClientsRepositories {
  Future<void> addClient(ClientsModel client);

  Future<List<ClientsModel>> getAllClients();

  Future<void> removeClient(String id);

  Future<void> updateClient(ClientsModel client);
}