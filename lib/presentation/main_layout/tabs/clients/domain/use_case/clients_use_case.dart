import 'package:injectable/injectable.dart';

import '../../data/model/clients_model.dart';
import '../../data/repositories/clients_repositories.dart';

@injectable
class ClientsUseCase {
  final ClientsRepositories clientsRepositories;

  ClientsUseCase({required this.clientsRepositories});

  Future<void> addClient(ClientsModel client) {
    return clientsRepositories.addClient(client);
  }

  Future<List<ClientsModel>> getAllClients() {
    return clientsRepositories.getAllClients();
  }

  Future<void> removeClient(String id) {
    return clientsRepositories.removeClient(id);
  }

  Future<void> updateClient(ClientsModel client) {
    return clientsRepositories.updateClient(client);
  }
}
