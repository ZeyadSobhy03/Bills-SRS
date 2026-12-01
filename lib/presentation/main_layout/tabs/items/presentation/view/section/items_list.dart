import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/tabs/items/presentation/view/section/price_block.dart';

import '../../../../../../../core/resources/assets/svg_manger.dart';
import '../../../../../../../core/resources/color/color_manger.dart';
import '../../../../../../../core/resources/widgets/card_decoration.dart';
import '../../../../../../../core/resources/widgets/svg_icon_btn.dart';
import '../../../data/model/items_model.dart';
import 'info_chip.dart';

class ItemsList extends StatelessWidget {
  const ItemsList({
    super.key,
    required this.items,
    required this.onEdit,
    required this.onDelete,
  });

  final List<ItemsModel> items;
  final ValueChanged<ItemsModel> onEdit;
  final ValueChanged<ItemsModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => ItemCard(
        item: items[index],
        index: index + 1,
        onEdit: () => onEdit(items[index]),
        onDelete: () => onDelete(items[index]),
      ).animate().fadeIn(delay: (80 * index).ms).slideY(begin: 0.1),
    );
  }
}

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.item,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  final ItemsModel item;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final profit = item.sellingPrice - item.buyingPrice;
    // final hasNotes = item.notes != null && item.notes!.trim().isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: ColorManger.primary.withValues(alpha: 0.1),
                child: Text(
                  '$index',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ColorManger.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (item.itemCode != null)
                      Text(
                        'Code: ${item.itemCode}',
                        style: TextStyle(
                          fontSize: 12,
                          color: ColorManger.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              SvgIconBtn(
                asset: SvgManger.edit,
                color: ColorManger.primary,
                effect: IconHoverEffect.tilt,
                tooltip: 'Edit',
                onTap: onEdit,
              ),
              const SizedBox(height: 16),
              SvgIconBtn(
                asset: SvgManger.delete,
                color: ColorManger.red,
                effect: IconHoverEffect.shake,
                tooltip: 'Delete',
                onTap: onDelete,
              )
            ],
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InfoChip(icon: Icons.business, text: item.companyName),
              InfoChip(icon: Icons.category_outlined, text: item.typeName),
              InfoChip(icon: Icons.straighten, text: item.unitName),


            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: PriceBlock(
                  label: 'Selling',
                  value: item.sellingPrice,
                  color: Colors.green.shade700,
                ),
              ),
              Expanded(
                child: PriceBlock(
                  label: 'Buying',
                  value: item.buyingPrice,
                  color: ColorManger.textSecondary,
                ),
              ),
              Expanded(
                child: PriceBlock(
                  label: 'Profit',
                  value: profit,
                  color: profit >= 0 ? Colors.green.shade700 : ColorManger.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
