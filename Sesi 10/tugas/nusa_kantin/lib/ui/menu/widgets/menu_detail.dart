import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/window_size.dart';

/// Displays detailed information for a selected [MenuItem] and adapts
/// its layout to the available parent space using [LayoutBuilder].
class MenuDetail extends StatelessWidget {
  const MenuDetail({
    super.key,
    required this.item,
    required this.quantityInOrder,
    required this.onAddToOrder,
  });

  final MenuItem? item;
  final int quantityInOrder;
  final ValueChanged<MenuItem> onAddToOrder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = item;

    if (selected == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Pilih menu untuk melihat detail.',
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 320;
        final horizontalPadding = isNarrow ? 16.0 : 24.0;

        return SingleChildScrollView(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailHeader(
                item: selected,
                isNarrow: isNarrow,
              ),
              const SizedBox(height: 16),
              Text(
                'Deskripsi',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                selected.deskripsi,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              if (quantityInOrder > 0) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Sudah di pesanan: $quantityInOrder porsi',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onAddToOrder(selected),
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Tambah ke Pesanan'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({
    required this.item,
    required this.isNarrow,
  });

  final MenuItem item;
  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconBox = Container(
      width: isNarrow ? 56 : 72,
      height: isNarrow ? 56 : 72,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        Icons.restaurant_menu,
        size: isNarrow ? 28 : 36,
        color: theme.colorScheme.onPrimaryContainer,
      ),
    );

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
          label: Text(item.kategori),
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
        ),
        const SizedBox(height: 8),
        Text(
          item.nama,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          formatRupiah(item.harga),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );

    if (isNarrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          iconBox,
          const SizedBox(height: 12),
          titleBlock,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        iconBox,
        const SizedBox(width: 16),
        Expanded(child: titleBlock),
      ],
    );
  }
}
