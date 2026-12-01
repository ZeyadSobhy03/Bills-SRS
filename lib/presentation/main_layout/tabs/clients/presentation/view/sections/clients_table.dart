import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/clients_model.dart';

class ClientsTable extends StatefulWidget {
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
  State<ClientsTable> createState() => _ClientsTableState();
}

class _ClientsTableState extends State<ClientsTable> with SingleTickerProviderStateMixin {

  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOutCubic));
    _enterCtrl.forward();
  }
  @override
  void dispose() {
    _enterCtrl.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: widget.clients.isEmpty
            ?  Padding(
          padding: EdgeInsets.all(32),
          child: Center(
            child: AppLottie(asset: LottieManger.noItemInBox,
            size: 120,
              fallback: Center(
                child: Text(
                  'No clients found',
                  style: TextStyle(
                    color: ColorManger.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

            ),
          ),
        )
            : LayoutBuilder(
          builder: (context, constraints) {
            debugPrint('Constraints maxWidth: ${constraints.maxWidth}');
            if (constraints.maxWidth < ClientsTable._mobileBreakpoint) {
              return _buildCards();
            }
            return Container(child: _buildTable(constraints.maxWidth));
          },
        ),
      ),
    );
  }

  Widget _buildTable(double maxWidth) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          color: ColorManger.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            left: BorderSide(color: ColorManger.primary, width: 4),
          ),
          boxShadow: const [
            BoxShadow(
              color: ColorManger.cardShadow,
              blurRadius: 12,
              offset: Offset(0, 2),
            ),
          ],
        ),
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
            rows: List.generate(widget.clients.length, (index) {
              final client = widget.clients[index];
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
      ),
    );
  }

  Widget _buildCards() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.clients.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final client = widget.clients[index];
        return _clientDetail(client).animate().fadeIn(delay: (80 * index).ms).slideY(begin: 0.1);;
      },
    );
  }


  Widget _clientDetail(ClientsModel client) {
    final name = (client.name ?? '').trim();
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            Positioned.fill(
              right: null,
              child: Container(width: 4, color: ColorManger.primary),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _avatar(initial),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Style.bold12tableHeader
                                    .copyWith(fontSize: 15),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _numberBadge('${client.number ?? ''}'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _info(Icons.phone_outlined, client.phone ?? ''),
                        _info(Icons.location_on_outlined, client.address ?? ''),
                      ],
                    ),
                  ),
                  _actions(client),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _avatar(String initial) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ColorManger.primary.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: TextStyle(
          color: ColorManger.primary,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _numberBadge(String number) {
    if (number.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: ColorManger.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '#$number',
        style: TextStyle(
          color: ColorManger.primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _info(IconData icon, String text) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: ColorManger.textSecondary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 12, color: ColorManger.textSecondary),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              style: Style.regular13tableCell,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actions(ClientsModel client) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: ColorManger.textSecondary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgIconBtn(
            asset: SvgManger.edit,
            color: ColorManger.primary,
            effect: IconHoverEffect.tilt,
            tooltip: 'Edit',
            onTap: () => widget.onEdit(client),
          ),
          const SizedBox(width: 4),
          SvgIconBtn(
            asset: SvgManger.delete,
            color: ColorManger.red,
            effect: IconHoverEffect.shake,
            tooltip: 'Delete',
            onTap: () => widget.onDelete(client),
          ),
        ],
      ),
    );
  }
}