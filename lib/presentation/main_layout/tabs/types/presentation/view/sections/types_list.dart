import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/assets/lottie_manger.dart';
import 'package:project/core/resources/assets/svg_manger.dart';
import 'package:project/core/resources/widgets/show_feed_back.dart';

import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/style/style.dart';
import '../../../../../../../core/resources/widgets/app_lottie.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/types_model.dart';
import '../../view_model/types_view_model.dart';

BoxDecoration get _cardDeco => BoxDecoration(
  color: ColorManger.white,
  borderRadius: BorderRadius.circular(14),
  border: Border(left: BorderSide(color: ColorManger.primary, width: 4)),
  boxShadow: const [
    BoxShadow(
      color: ColorManger.cardShadow,
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ],
);

class TypesList extends StatefulWidget {
  const TypesList({super.key, required this.onEdit});

  final ValueChanged<TypesModel> onEdit;

  @override
  State<TypesList> createState() => _TypesListState();
}

class _TypesListState extends State<TypesList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  Future<void> _delete(BuildContext context, TypesModel t) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ColorManger.white,

        title: const Text('Delete type'),
        content: Text('Delete "${t.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: ColorManger.red),
            ),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<TypesCubit>().removeType(t.id!);
      showFeedback(
        asset: LottieManger.successCheck,
        fallbackIcon: Icons.delete_outline,
        text: "Type deleted success",
        color: ColorManger.red,
        context: context,
      );
    }
    if(ok == false && context.mounted) {
      showFeedback(
        asset: LottieManger.error,
        fallbackIcon: Icons.delete_outline,
        text: "Type deletion canceled",
        color: ColorManger.red,
        context: context,
      );
    }

  }

  @override
  void initState() {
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
    return BlocBuilder<TypesCubit, TypesState>(
      builder: (context, state) {
        if (state.loading && state.types.isEmpty) {
          return Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: AppLottie(
                asset: LottieManger.loading,

                fallback: const CircularProgressIndicator(
                  color: ColorManger.primary,
                ),
                repeat: true,
                size: 100,
              ),
            ),
          );
        }
        if (state.types.isEmpty) {
          return AppLottie(
            size: 200,
            asset: LottieManger.noItemInBox,
            fallback: const Text('No types found'),
          );
        }

        return LayoutBuilder(
          builder: (context, c) => c.maxWidth >= 700
              ? FadeTransition(
                  opacity: _fade,
                  child: SlideTransition(
                    position: _slide,
                    child: _TypesTable(
                      types: state.types,
                      onEdit: widget.onEdit,
                      onDelete: (t) => _delete(context, t),
                    ),
                  ),
                )
              : _TypesMobileList(
                  types: state.types,
                  onEdit: widget.onEdit,
                  onDelete: (t) => _delete(context, t),
                ),
        );
      },
    );
  }
}

class _RowActions extends StatelessWidget {
  const _RowActions({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgIconBtn(
          asset: SvgManger.edit,
          color: ColorManger.primary,
          effect: IconHoverEffect.tilt,
          tooltip: 'Edit',
          onTap: onEdit,
        ),
        const SizedBox(width: 8),
        SvgIconBtn(
          asset: SvgManger.delete,
          color: ColorManger.red,
          effect: IconHoverEffect.shake,
          tooltip: 'Delete',
          onTap: onDelete,
        ),
      ],
    );
  }
}

class _TypesTable extends StatelessWidget {
  const _TypesTable({
    required this.types,
    required this.onEdit,
    required this.onDelete,
  });

  final List<TypesModel> types;
  final ValueChanged<TypesModel> onEdit;
  final ValueChanged<TypesModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorManger.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: ColorManger.primary, width: 4)),
      ),
      child: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: c.maxWidth),
            child: DataTable(
              border: TableBorder(
                horizontalInside: BorderSide(
                  color: ColorManger.white,
                  width: 0.5,
                ),
              ),
              headingTextStyle: Style.bold12tableHeader,
              dataTextStyle: Style.regular13tableCell,
              decoration: BoxDecoration(
                color: ColorManger.white,
                borderRadius: BorderRadius.circular(12),
              ),
              dividerThickness: 1,

              columns: const [
                DataColumn(label: Text('COMPANY')),
                DataColumn(label: Text('TYPE NAME')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: [
                for (final t in types)
                  DataRow(
                    cells: [
                      DataCell(Text(t.companyName ?? '-')),
                      DataCell(Text(t.name)),
                      DataCell(
                        _RowActions(
                          onEdit: () => onEdit(t),
                          onDelete: () => onDelete(t),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───── Mobile ─────
class _TypesMobileList extends StatelessWidget {
  const _TypesMobileList({
    required this.types,
    required this.onEdit,
    required this.onDelete,
  });

  final List<TypesModel> types;
  final ValueChanged<TypesModel> onEdit;
  final ValueChanged<TypesModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: types.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final t = types[i];
        return Container(
          decoration: _cardDeco,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Leading Icon
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: ColorManger.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.category, color: ColorManger.primary),
                ),

                const SizedBox(width: 12),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.name,
                        style: Style.semiBold14section,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 6),

                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          if (t.companyName != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManger.primary.withValues(
                                  alpha: 0.08,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                t.companyName!,
                                style: Style.regular13cardDesc.copyWith(
                                  color: ColorManger.primary,
                                ),
                              ),
                            ),

                          if (t.notes != null && t.notes!.isNotEmpty)
                            Text(t.notes!, style: Style.regular13cardDesc),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Actions
                _RowActions(
                  onEdit: () => onEdit(t),
                  onDelete: () => onDelete(t),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: (80 * i).ms).slideY(begin: 0.1);
      },
    );
  }
}
