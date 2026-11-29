import 'package:injectable/injectable.dart';
import 'package:project/core/error/app_exception.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/data_source/clients_remote_data_source.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: ClientsRemoteDataSource)
class ClientsSupabaseDataSource implements ClientsRemoteDataSource {
  final supabase = Supabase.instance.client;

  static const String clientsTableName = 'clients';

  @override
  Future<void> addClient(ClientsModel client) async {
    try {
      await supabase.from(clientsTableName).insert(client.toJson());
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<List<ClientsModel>> getAllClients() async {
    try {
      final response = await supabase
          .from(clientsTableName)
          .select()
          .order('id', ascending: true);
      return (response as List)
          .map((e) => ClientsModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> removeClient(String id) async {
    try {
      if (id.isEmpty) {
        throw AppException('Client ID cannot be empty');
      }
      await supabase.from(clientsTableName).delete().eq('id', id);
    } catch (e) {
      throw AppException.from(e);
    }
  }

  @override
  Future<void> updateClient(ClientsModel client) async {
    try {
      if (client.id == null) {
        throw AppException('Client ID cannot be null for update');
      }
      await supabase
          .from(clientsTableName)
          .update(client.toJson())
          .eq('id', client.id!);
    } catch (e) {
      throw AppException.from(e);
    }
  }
}
