import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/window_size.dart';

/// Displays menu items as a vertical scrollable list for compact screens.
class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.items,
    required this.selectedItemId,
    required this.onSelectItem,
    required this.onAddToOrder,
  });

  final List<MenuItem> items;
  final String? selectedItemId;
  final ValueChanged<MenuItem> onSelectItem;
  final ValueChanged<MenuItem> onAddToOrder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (items.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Belum ada menu pada kategori ini.'),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = item.id == selectedItemId;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: isSelected ? 2 : 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => onSelectItem(item),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final leadingIcon = Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.fastfood_outlined,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  );

                  final details = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.kategori,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formatRupiah(item.harga),
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );

                  final addButton = IconButton.filledTonal(
                    tooltip: 'Tambah ${item.nama}',
                    onPressed: () => onAddToOrder(item),
                    icon: const Icon(Icons.add),
                  );

                  if (constraints.maxWidth < 180) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        leadingIcon,
                        const SizedBox(height: 8),
                        details,
                        const SizedBox(height: 8),
                        addButton,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      leadingIcon,
                      const SizedBox(width: 12),
                      Expanded(child: details),
                      const SizedBox(width: 8),
                      addButton,
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
