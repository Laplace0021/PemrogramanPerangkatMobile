import 'package:flutter/material.dart';
import 'package:wonderpass/domain/models/park_zone.dart';
import 'shared_widgets.dart';

class FloorMap extends StatelessWidget {
  final List<ParkZone> zones;
  final String? selectedZoneId;
  final ValueChanged<ParkZone>? onZoneTap;

  const FloorMap({super.key, required this.zones, this.selectedZoneId, this.onZoneTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: AspectRatio(
            aspectRatio: 1.2,
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                final h = c.maxHeight;
                return Stack(
                  children: [
                    for (final z in zones)
                      Positioned(
                        left: z.mapLeft * w,
                        top: z.mapTop * h,
                        width: z.mapWidth * w,
                        height: z.mapHeight * h,
                        child: Padding(
                          padding: const EdgeInsets.all(2), // Kurangi padding
                          child: _ZoneCell(zone: z, selected: z.id == selectedZoneId, onTap: onZoneTap == null ? null : () => onZoneTap!(z)),
                        ),
                      ),
                    Positioned(
                      left: 0, right: 0, bottom: 12,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(20)),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.castle, size: 14, color: Colors.white),
                              SizedBox(width: 6),
                              Text('MAIN STREET GATE', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final level in const ['Rendah', 'Sedang', 'Padat']) ...[
              Container(width: 10, height: 10, decoration: BoxDecoration(color: crowdFg(level), shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text(level, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cs.onSurfaceVariant)),
              const SizedBox(width: 16),
            ],
          ],
        ),
      ],
    );
  }
}

class _ZoneCell extends StatelessWidget {
  final ParkZone zone;
  final bool selected;
  final VoidCallback? onTap;
  const _ZoneCell({required this.zone, required this.selected, this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fg = crowdFg(zone.crowdLevel);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: crowdBg(zone.crowdLevel),
        borderRadius: BorderRadius.circular(10), // Sedikit lebih kotak
        border: Border.all(color: selected ? cs.primary : fg.withValues(alpha: 0.3), width: selected ? 2.5 : 1),
        boxShadow: selected ? [BoxShadow(color: cs.primary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 2))] : null,
      ),
      child: InkWell(
        onTap: onTap, borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(categoryIcon(zone.category), size: 16, color: fg), // Ikon diperkecil
              const SizedBox(height: 2),
              Flexible( // Tambahkan Flexible agar text tidak overflow
                child: FittedBox( // Ini akan mengecilkan teks otomatis jika kepanjangan
                  fit: BoxFit.scaleDown,
                  child: Text(
                    zone.name, 
                    textAlign: TextAlign.center, 
                    maxLines: 1, // Cuma boleh 1 baris
                    overflow: TextOverflow.ellipsis, 
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}