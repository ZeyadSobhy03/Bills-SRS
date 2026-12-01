import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/clients/presentation/view/sections/clients_card.dart';
import 'package:project/presentation/main_layout/tabs/clients/presentation/view/sections/clients_table.dart';

import '../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../core/resources/widgets/show_feed_back.dart';
import '../../data/model/clients_model.dart';
import '../view_model/clients_view_model.dart';

class Clients extends StatefulWidget {
  const Clients({super.key});

  @override
  State<Clients> createState() => _ClientsState();
}

class _ClientsState extends State<Clients> {
  ClientsModel? _editingClient;

  @override
  void initState() {
    context.read<ClientsCubit>().init();
    super.initState();
  }

  void _onEdit(ClientsModel client) {
    setState(() {
      _editingClient = client;
    });
  }

  void _onEditDone() {
    setState(() {
      _editingClient = null;
    });
  }

  void _onDelete(ClientsModel client) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ColorManger.white,
        title: const Text('Delete Item'),
        content: Text('Are you sure you want to delete "${client.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    if (_editingClient?.id == client.id) _onEditDone();
    await context.read<ClientsCubit>().removeClient(client.id!);
    if (!mounted) return;
    showFeedback(
      asset: LottieManger.success,
      fallbackIcon: Icons.check_circle_outline,
      text: "Item delete successfully",
      color: ColorManger.green,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClientsCubit, ClientsStates>(
      builder: (context, state) {
        if (state.status == ClientsStatus.loading) {
          return AppLottie(
            asset: LottieManger.loading,
            size: 120,
            repeat: true,
            fallback: const CircularProgressIndicator(
              color: ColorManger.primary,
            ),
          );
        }
        final clients = state.clients;

        return LayoutBuilder(
          builder: (context, constraints) {
            final small = constraints.maxWidth < 700;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: small ? 16 : 48,
                vertical: small ? 16 : 36,
              ),
              child: Column(
                children: [
                  ClientsCard(
                    editingClient: _editingClient,
                    onEditDone: _onEditDone,
                  ),
                  const SizedBox(height: 16),
                  ClientsTable(
                    onEdit: _onEdit,
                    onDelete: _onDelete,
                    clients: clients,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
