import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/widgets/app_lottie.dart';
import 'package:project/presentation/main_layout/tabs/items/data/model/items_model.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/section/item_card.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/section/item_table.dart';

import '../../../../../../core/resources/assets/lottie_manger.dart';
import '../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../core/resources/widgets/show_feed_back.dart';
import '../view_model/items_view_model.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  ItemsModel? _editingItem;

  @override
  void initState() {
    super.initState();
    context.read<ItemsCubit>().init();
  }

  void _onEdit(ItemsModel item) => setState(() => _editingItem = item);

  void _onEditDone() => setState(() => _editingItem = null);

  Future<void> _onDelete(ItemsModel item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: ColorManger.white,
        title: const Text('Delete Item'),
        content: Text('Are you sure you want to delete "${item.name}"?'),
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
    if (_editingItem?.id == item.id) _onEditDone();
    context.read<ItemsCubit>().removeItem(item.id!);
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final small = constraints.maxWidth < 700;

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: small ? 16 : 48,
              vertical: small ? 16 : 36,
            ),
            child: Column(
              children: [
                ItemCard(editingItem: _editingItem, onEditDone: _onEditDone),
                const SizedBox(height: 16),
                BlocBuilder<ItemsCubit, ItemsState>(
                  builder: (context, state) {
                    if (state.status == ItemsStatus.loading) {
                      return Center(
                        child: AppLottie(
                          asset: LottieManger.loading,
                          size: 120,
                          repeat: true,
                          fallback: Center(
                            child: CircularProgressIndicator(
                              color: ColorManger.primary,
                            ),
                          ),
                        ),
                      );
                    }
          
                    return ItemTable(
                      items: state.items,
                      onEdit: _onEdit,
                      onDelete: _onDelete,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
