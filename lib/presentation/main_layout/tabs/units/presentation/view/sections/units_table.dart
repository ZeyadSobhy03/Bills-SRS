import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/units/data/model/units_model.dart';
import 'package:project/presentation/main_layout/tabs/units/presentation/view/sections/units_list.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';

class UnitsTable extends StatelessWidget {
  const UnitsTable({
    super.key,
    required this.units,
    required this.onEdit,
    required this.onDelete,
  });

  final List<UnitsModel> units;
  final ValueChanged<UnitsModel> onEdit;
  final ValueChanged<UnitsModel> onDelete;

  static const double _mobileBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    if (units.isEmpty) {
      return AppLottie(
        asset: LottieManger.loading,
        fallback: CircularProgressIndicator(color: ColorManger.primary),
repeat: true,
        size: 120,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < _mobileBreakpoint;

        return isCompact
            ? UnitsList(units: units, onEdit: onEdit, onDelete: onDelete)
            : _UnitsDataTable(
                units: units,
                onEdit: onEdit,
                onDelete: onDelete,
                minWidth: constraints.maxWidth,
              );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: cardDecoration(),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.straighten, size: 48, color: ColorManger.textSecondary),
          SizedBox(height: 12),
          Text(
            'No units yet',
            style: TextStyle(fontSize: 14, color: ColorManger.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _UnitsDataTable extends StatefulWidget {
  const _UnitsDataTable({
    required this.units,
    required this.onEdit,
    required this.onDelete,
    required this.minWidth,
  });

  final List<UnitsModel> units;
  final ValueChanged<UnitsModel> onEdit;
  final ValueChanged<UnitsModel> onDelete;
  final double minWidth;

  @override
  State<_UnitsDataTable> createState() => _UnitsDataTableState();
}

class _UnitsDataTableState extends State<_UnitsDataTable> with SingleTickerProviderStateMixin {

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
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: cardDecoration(),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: widget.minWidth - 32),
              child: DataTable(
                headingTextStyle: Style.bold12tableHeader,
                dataTextStyle: Style.regular13tableCell,
                dividerThickness: 1,
                columns: const [
                  DataColumn(label: Text('#')),
                  DataColumn(label: Text('UNIT NAME')),
                  DataColumn(label: Text('ACTIONS')),
                ],
                rows: [
                  for (var i = 0; i < widget.units.length; i++)
                    DataRow(
                      cells: [
                        DataCell(Text('${i + 1}')),
                        DataCell(Text(widget.units[i].name)),
                        DataCell(
                          Row(
                            children: [
                              SvgIconBtn(
                                asset: SvgManger.edit,
                                color: ColorManger.primary,
                                effect: IconHoverEffect.tilt,
                                tooltip: 'Edit',
                                onTap: () => widget.onEdit(widget.units[i]),
                              ),
                              const SizedBox(width: 8),
                              SvgIconBtn(
                                asset: SvgManger.delete,
                                color: ColorManger.red,
                                effect: IconHoverEffect.shake,
                                tooltip: 'Delete',
                                onTap: () => widget.onDelete(widget.units[i]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
