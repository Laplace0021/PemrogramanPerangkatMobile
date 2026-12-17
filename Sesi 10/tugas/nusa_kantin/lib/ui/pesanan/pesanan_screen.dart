import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import '../menu/menu_view_model.dart';

/// Displays active canteen orders and total price, adapting cleanly
/// across portrait, landscape, and tablet layouts.
class PesananScreen extends StatelessWidget {
  const PesananScreen({
    super.key,
    required this.viewModel,
  });

  final MenuViewModel viewModel;

  void _confirmCheckout(BuildContext context) {
    final total = formatRupiah(viewModel.totalHarga);
    viewModel.clearOrders();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Pesanan ($total) berhasil dikirim ke kantin!'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    // HP portrait -> compact (kolom), selain itu (tablet / HP landscape) ->
    // daftar dan ringkasan berdampingan.
    final useSideBySide =
        getWindowSizeClass(context) != WindowSizeClass.compact;

    return SafeArea(
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          final orders = viewModel.orderItems;

          if (orders.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 64,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada pesanan',
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pilih menu dari halaman Menu untuk mulai memesan.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          final orderList = ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              return _OrderItemCard(
                orderItem: orders[index],
                onIncrement: () =>
                    viewModel.addToOrder(orders[index].menuItem),
                onDecrement: () =>
                    viewModel.decrementOrder(orders[index].menuItem.id),
                onRemove: () =>
                    viewModel.removeOrder(orders[index].menuItem.id),
              );
            },
          );

          final summaryPanel = _OrderSummaryCard(
            totalItems: viewModel.totalItemCount,
            totalHarga: viewModel.totalHarga,
            onClear: viewModel.clearOrders,
            onCheckout: () => _confirmCheckout(context),
          );

          if (useSideBySide) {
            return LayoutBuilder(
              builder: (context, constraints) {
                // Ringkasan dibatasi lebarnya agar teks tidak melebar jauh
                // di layar besar.
                final summaryWidth =
                    (constraints.maxWidth * 0.32).clamp(280.0, 420.0);
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: orderList),
                    const VerticalDivider(width: 1),
                    SizedBox(
                      width: summaryWidth,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: summaryPanel,
                      ),
                    ),
                  ],
                );
              },
            );
          }

          return Column(
            children: [
              Expanded(child: orderList),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: summaryPanel,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  const _OrderItemCard({
    required this.orderItem,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final OrderItem orderItem;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = orderItem.menuItem;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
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
                        '${formatRupiah(item.harga)} / porsi',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus ${item.nama}',
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton.outlined(
                      tooltip: 'Kurangi ${item.nama}',
                      onPressed: onDecrement,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '${orderItem.jumlah}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton.outlined(
                      tooltip: 'Tambah ${item.nama}',
                      onPressed: onIncrement,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                Text(
                  formatRupiah(orderItem.subtotal),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  const _OrderSummaryCard({
    required this.totalItems,
    required this.totalHarga,
    required this.onClear,
    required this.onCheckout,
  });

  final int totalItems;
  final int totalHarga;
  final VoidCallback onClear;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Text(
                  'Total ($totalItems item)',
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  formatRupiah(totalHarga),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: onClear,
                  child: const Text('Kosongkan'),
                ),
                FilledButton.icon(
                  onPressed: onCheckout,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Pesan Sekarang'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
