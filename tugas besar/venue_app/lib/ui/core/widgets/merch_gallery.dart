import 'package:flutter/material.dart';
import 'package:wonderpass/domain/models/park_insight.dart';

const _gradients = <List<Color>>[
  [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
  [Color(0xFFB45309), Color(0xFFF59E0B)],
  [Color(0xFF9D174D), Color(0xFFEC4899)],
  [Color(0xFF0F766E), Color(0xFF06B6D4)],
];

/// Galeri banner merch yang bisa digeser (slideable) untuk ringkasan di Beranda.
class MerchGallery extends StatefulWidget {
  final List<ParkInsight> items;
  final int userPoints;
  const MerchGallery({super.key, required this.items, required this.userPoints});

  @override
  State<MerchGallery> createState() => _MerchGalleryState();
}

class _MerchGalleryState extends State<MerchGallery> {
  final _controller = PageController(viewportFraction: 0.88);
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    if (widget.items.isEmpty) {
      return const Text('Belum ada merch tersedia.');
    }
    return Column(
      children: [
        SizedBox(
          height: 176,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.items.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: _MerchBanner(
                item: widget.items[i],
                colors: _gradients[i % _gradients.length],
                userPoints: widget.userPoints,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.items.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == _page ? cs.primary : cs.outlineVariant,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Grid galeri merch lengkap untuk halaman navigasi Merch.
class MerchGalleryGrid extends StatelessWidget {
  final List<ParkInsight> items;
  final int userPoints;
  const MerchGalleryGrid({
    super.key,
    required this.items,
    required this.userPoints,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('Belum ada merch tersedia.'));
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, i) => _MerchGridCard(
        item: items[i],
        colors: _gradients[i % _gradients.length],
        userPoints: userPoints,
      ),
    );
  }
}

class _MerchGridCard extends StatelessWidget {
  final ParkInsight item;
  final List<Color> colors;
  final int userPoints;
  const _MerchGridCard({
    required this.item,
    required this.colors,
    required this.userPoints,
  });

  bool get _unlocked => userPoints >= item.requiredPoints;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final remaining = item.requiredPoints - userPoints;
    return Card(
      elevation: _unlocked ? 4 : 0,
      shadowColor: _unlocked ? cs.primary.withValues(alpha: 0.3) : null,
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: _unlocked ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5),
          width: _unlocked ? 1.8 : 1,
        ),
      ),
      child: InkWell(
        onTap: () => showMerchSheet(context, item, userPoints),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(item.emoji, style: const TextStyle(fontSize: 54)),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          _unlocked
                              ? (item.requiredPoints == 0 ? 'GRATIS' : 'TERBUKA')
                              : '-$remaining POIN',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.requiredPoints == 0 ? '0 Poin' : '${item.requiredPoints} Poin',
                          style: TextStyle(
                            color: cs.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(
                          _unlocked ? Icons.redeem : Icons.lock_outline,
                          size: 16,
                          color: _unlocked ? cs.primary : cs.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MerchBanner extends StatelessWidget {
  final ParkInsight item;
  final List<Color> colors;
  final int userPoints;
  const _MerchBanner({
    required this.item,
    required this.colors,
    required this.userPoints,
  });

  bool get _unlocked => userPoints >= item.requiredPoints;

  @override
  Widget build(BuildContext context) {
    final remaining = item.requiredPoints - userPoints;
    return Material(
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      child: InkWell(
        onTap: () => showMerchSheet(context, item, userPoints),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: 12,
                bottom: 6,
                child: Text(item.emoji, style: const TextStyle(fontSize: 76)),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        _unlocked
                            ? (item.requiredPoints == 0 ? 'GRATIS' : 'BISA DITUKAR')
                            : 'KURANG $remaining POIN',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 190,
                      child: Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.requiredPoints == 0 ? '0 Poin' : '${item.requiredPoints} Poin',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Detail merch + tombol tukar (UI saja).
void showMerchSheet(BuildContext context, ParkInsight item, int userPoints) {
  final unlocked = userPoints >= item.requiredPoints;
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final cs = Theme.of(sheetContext).colorScheme;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: Text(item.emoji, style: const TextStyle(fontSize: 64))),
            const SizedBox(height: 8),
            Text(item.title,
                textAlign: TextAlign.center,
                style: Theme.of(sheetContext)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(item.summary,
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(height: 12),
            Text(item.metricLabel,
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.primary, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: unlocked
                  ? () {
                      final messenger = ScaffoldMessenger.of(context);
                      Navigator.of(sheetContext).pop();
                      messenger.showSnackBar(SnackBar(
                        content: Text(
                            'Tunjukkan layar ini di Emporium Main Street untuk ${item.title}.'),
                      ));
                    }
                  : null,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              child: Text(unlocked
                  ? 'Tukar Sekarang'
                  : 'Butuh ${item.requiredPoints - userPoints} poin lagi'),
            ),
          ],
        ),
      );
    },
  );
}