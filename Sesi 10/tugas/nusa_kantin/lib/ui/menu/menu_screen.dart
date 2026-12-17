import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

/// Displays the campus canteen menu with responsive list/grid and detail layouts.
class MenuScreen extends StatelessWidget {
  const MenuScreen({
    super.key,
    required this.viewModel,
  });

  final MenuViewModel viewModel;

  void _handleAddToOrder(BuildContext context, MenuItem item) {
    viewModel.addToOrder(item);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${item.nama} ditambahkan ke pesanan'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _showCompactDetail(BuildContext context, MenuItem item) {
    viewModel.selectItem(item);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.8,
              ),
              child: MenuDetail(
                item: item,
                quantityInOrder: viewModel.quantityFor(item.id),
                onAddToOrder: (selected) {
                  _handleAddToOrder(context, selected);
                  Navigator.of(sheetContext).pop();
                },
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final windowSize = getWindowSizeClass(context);
    final isCompact = windowSize == WindowSizeClass.compact;

    return SafeArea(
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          final items = viewModel.filteredItems;
          final selectedItem = viewModel.selectedItem;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: viewModel.categories.map((category) {
                    final isSelected = category == viewModel.selectedCategory;
                    return FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) => viewModel.selectCategory(category),
                    );
                  }).toList(growable: false),
                ),
              ),
              Expanded(
                child: isCompact
                    ? MenuList(
                        items: items,
                        selectedItemId: selectedItem?.id,
                        onSelectItem: (item) =>
                            _showCompactDetail(context, item),
                        onAddToOrder: (item) =>
                            _handleAddToOrder(context, item),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          // Lebar panel detail dibatasi agar tetap nyaman
                          // dibaca di layar sempit maupun lebar.
                          final detailWidth =
                              (constraints.maxWidth * 0.4)
                                  .clamp(280.0, 440.0);
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: MenuGrid(
                                  items: items,
                                  selectedItemId: selectedItem?.id,
                                  onSelectItem: viewModel.selectItem,
                                  onAddToOrder: (item) =>
                                      _handleAddToOrder(context, item),
                                ),
                              ),
                              const VerticalDivider(width: 1),
                              SizedBox(
                                width: detailWidth,
                                child: MenuDetail(
                                  item: selectedItem,
                                  quantityInOrder: selectedItem == null
                                      ? 0
                                      : viewModel.quantityFor(selectedItem.id),
                                  onAddToOrder: (item) =>
                                      _handleAddToOrder(context, item),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
