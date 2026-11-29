import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';
import 'package:project/presentation/main_layout/tabs/clients/presentation/view_model/clients_view_model.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/custom_text.dart';
import '../../../../../../../core/resources/widgets/custom_text_formed_filed.dart';
import '../../../../company_data/presentation/view/section/action.dart';

class ClientsCard extends StatefulWidget {
  const ClientsCard({super.key, this.onEditDone, this.editingClient});

  final VoidCallback? onEditDone;
  final ClientsModel? editingClient;

  @override
  State<ClientsCard> createState() => _ClientsCardState();
}

class _ClientsCardState extends State<ClientsCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _numberController = TextEditingController();

  bool get _isEditing => widget.editingClient != null;

  @override
  void initState() {
    super.initState();
    _fillForm(widget.editingClient);
  }

  @override
  void didUpdateWidget(covariant ClientsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editingClient?.id != oldWidget.editingClient?.id) {
      _fillForm(widget.editingClient);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _fillForm(ClientsModel? client) {
    _nameController.text = client?.name ?? '';
    _addressController.text = client?.address ?? '';
    _phoneController.text = client?.phone ?? '';
    _numberController.text = '';
  }

  void _clearForm() {
    _nameController.clear();
    _addressController.clear();
    _phoneController.clear();
    _numberController.clear();
    _formKey.currentState?.reset();
  }

  void _cancel() {
    _clearForm();
    widget.onEditDone?.call();
  }

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final client = ClientsModel(
      id: widget.editingClient?.id,
      name: _nameController.text.trim(),
      address: _addressController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    final cubit = context.read<ClientsCubit>();
    if (_isEditing) {
      await cubit.updateClient(client);
    } else {
      await cubit.addClient(client);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
          decoration: BoxDecoration(
            color: ColorManger.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: ColorManger.cardShadow,
                blurRadius: 12,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: BlocConsumer<ClientsCubit, ClientsStates>(
            listenWhen: (p, c) => p.status != c.status,
            listener: (context, state) {
              if (state.status == ClientsStatus.added) {
                _cancel();
                _showSnack('Client added successfully', ColorManger.success);
              } else if (state.status == ClientsStatus.updated) {
                _cancel();
                _showSnack('Client updated successfully', ColorManger.success);
              } else if (state.status == ClientsStatus.removed) {
                _showSnack('Client deleted successfully', ColorManger.success);
              } else if (state.status == ClientsStatus.error) {
                _showSnack(
                  state.error ?? 'An error occurred',
                  ColorManger.error,
                );
              }
            },
            builder: (context, state) {
              final isSaving = state.status == ClientsStatus.saving;
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _isEditing ? 'Edit Client' : 'Clients',
                      style: Style.bold22title,
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      text: _isEditing
                          ? 'Update the client details.'
                          : 'Add a client to sell to.',
                      style: Style.regular13subtitle,
                    ),
                    const SizedBox(height: 24),
                    CustomTextFormedFiled(
                      label: 'CLIENT NAME',
                      controller: _nameController,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'CLIENT Name is required'
                          : null,
                    ),
                    CustomTextFormedFiled(
                      label: 'PHONE',
                      controller: _phoneController,
                      maxLines: 1,
                      validator: (p0) {
                        if (p0 == null || p0.trim().isEmpty) {
                          return 'Phone is required';
                        }
                        if (!RegExp(r'^\+?\d{10,15}$').hasMatch(p0.trim())) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                    ),
                    CustomTextFormedFiled(
                      label: 'NUMBER',
                      controller: _numberController,
                      enabled: true,
                      readOnly: true,
                      hint: 'Auto generated',
                    ),
                    CustomTextFormedFiled(
                      label: 'ADDRESS',
                      controller: _addressController,
                      validator: (p0) {
                        if (p0 == null || p0.trim().isEmpty) {
                          return 'Address is required';
                        }
                        return null;
                      },
                      maxLines: 1,
                    ),
                    ActionButton(
                      isSaving: isSaving,
                      onCancel: _cancel,
                      onSave: _save,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}