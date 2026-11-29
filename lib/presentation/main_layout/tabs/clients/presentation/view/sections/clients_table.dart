import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../data/model/clients_model.dart';

class ClientsTable extends StatelessWidget {
  const ClientsTable({
    super.key,
    required this.clients,
    required this.onEdit,
    required this.onDelete,
  });

  final List<ClientsModel> clients;
  final ValueChanged<ClientsModel> onEdit;
  final ValueChanged<ClientsModel> onDelete;

  static const double _mobileBreakpoint = 700;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
      child: clients.isEmpty
          ? const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: Text(
            'No clients yet',
            style: TextStyle(
              fontSize: 13,
              color: ColorManger.textSecondary,
            ),
          ),
        ),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          debugPrint('Constraints maxWidth: ${constraints.maxWidth}');
          if (constraints.maxWidth < _mobileBreakpoint) {
            return _buildCards();
          }
          return _buildTable(constraints.maxWidth);
        },
      ),
    );
  }

  Widget _buildTable(double maxWidth) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: maxWidth),
        child: DataTable(
          headingTextStyle: Style.bold12tableHeader,
          dataTextStyle: Style.regular13tableCell,
          dividerThickness: 1,
          columns: const [
            DataColumn(label: Text('#')),
            DataColumn(label: Text('CLIENT NAME')),
            DataColumn(label: Text('PHONE NUMBER')),
            DataColumn(label: Text('NUMBER')),
            DataColumn(label: Text('ADDRESS')),
            DataColumn(label: Text('ACTIONS')),
          ],
          rows: List.generate(clients.length, (index) {
            final client = clients[index];
            return DataRow(cells: [
              DataCell(Text('${index + 1}')),
              DataCell(Text(client.name ?? '')),
              DataCell(Text(client.phone ?? '')),
              DataCell(Text('${client.number ?? ''}')),
              DataCell(Text(client.address ?? '')),
              DataCell(_actions(client)),
            ]);
          }),
        ),
      ),
    );
  }

  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: clients.length,
      separatorBuilder: (_, _) => const Divider(height: 24),
      itemBuilder: (context, index) {
        final client = clients[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    client.name ?? '',
                    style: Style.bold12tableHeader.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 6),
                  _info(Icons.phone, client.phone ?? ''),
                  _info(Icons.tag, '${client.number ?? ''}'),
                  _info(Icons.location_on_outlined, client.address ?? ''),
                ],
              ),
            ),
            _actions(client),
          ],
        );
      },
    );
  }

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(icon, size: 14, color: ColorManger.textSecondary),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: Style.regular13tableCell,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actions(ClientsModel client) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.edit, color: ColorManger.primary),
          onPressed: () => onEdit(client),
        ),
        IconButton(
          icon: Icon(Icons.delete, color: ColorManger.red),
          onPressed: () => onDelete(client),
        ),
      ],
    );
  }
}