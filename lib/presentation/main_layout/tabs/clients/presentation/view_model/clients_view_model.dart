import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:project/presentation/main_layout/tabs/clients/domain/use_case/clients_use_case.dart';

@injectable
class ClientsCubit extends Cubit<ClientsStates> {
  final ClientsUseCase clientsUseCase;

  ClientsCubit({required this.clientsUseCase}) : super(ClientsStates());

  Future<void> init() async {
    emit(state.copyWith(status: ClientsStatus.loading));
    try {
      final clients = await clientsUseCase.getAllClients();
      emit(state.copyWith(status: ClientsStatus.loaded, clients: clients));
    } catch (e) {
      emit(state.copyWith(status: ClientsStatus.error, error: e.toString()));
    }
  }

  Future<void> addClient(ClientsModel client) async {
    emit(state.copyWith(status: ClientsStatus.saving));
    try {
      await clientsUseCase.addClient(client);
      final clients = await clientsUseCase.getAllClients();
      emit(state.copyWith(status: ClientsStatus.added, clients: clients));
    } catch (e) {
      emit(state.copyWith(status: ClientsStatus.error, error: e.toString()));
    }
  }

  Future<void> updateClient(ClientsModel client) async {
    emit(state.copyWith(status: ClientsStatus.saving));
    try {
      await clientsUseCase.updateClient(client);
      final clients = await clientsUseCase.getAllClients();
      emit(state.copyWith(status: ClientsStatus.updated, clients: clients));
    } catch (e) {
      emit(state.copyWith(status: ClientsStatus.error, error: e.toString()));
    }
  }

  Future<void> removeClient(String id) async {
    try {
      await clientsUseCase.removeClient(id);
      final clients = await clientsUseCase.getAllClients();
      emit(state.copyWith(status: ClientsStatus.removed, clients: clients));
    } catch (e) {
      emit(state.copyWith(status: ClientsStatus.error, error: e.toString()));
    }
  }
}

enum ClientsStatus {
  initial,
  loading,
  saving,
  loaded,
  added,
  updated,
  removed,
  error,
}

class ClientsStates {
  final ClientsStatus status;
  final List<ClientsModel> clients;
  final String? error;

 const ClientsStates({
    this.status = ClientsStatus.initial,
    this.clients = const [],
    this.error,
  });

  ClientsStates copyWith({
    ClientsStatus? status,
    List<ClientsModel>? clients,
    String? error,
  }) {
    return ClientsStates(
      status: status ?? this.status,
      clients: clients ?? this.clients,
      error: error,
    );
  }
}
