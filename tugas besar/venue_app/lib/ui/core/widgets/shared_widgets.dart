import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:park_flow/data/repositories/park_mission_repository.dart';
import 'package:park_flow/domain/models/park_mission.dart';
import 'package:park_flow/domain/models/park_zone.dart';
import 'mission_photo_sheet.dart';

IconData categoryIcon(String category) => switch (category) {
      'Wahana' => Icons.castle, 'Parade' => Icons.celebration, 'Kuliner' => Icons.icecream, _ => Icons.place,
    };

Color crowdBg(String level) => switch (level) {
      'Rendah' => const Color(0xFFDCFCE7), 'Sedang' => const Color(0xFFFEF3C7), 'Padat' => const Color(0xFFFEE2E2), _ => const Color(0xFFF3F4F6),
    };

Color crowdFg(String level) => switch (level) {
      'Rendah' => const Color(0xFF16A34A), 'Sedang' => const Color(0xFFD97706), 'Padat' => const Color(0xFFDC2626), _ => const Color(0xFF6B7280),
    };

class CrowdLevelChip extends StatelessWidget {
  final String crowdLevel;
  const CrowdLevelChip({super.key, required this.crowdLevel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: crowdBg(crowdLevel), borderRadius: BorderRadius.circular(9999)),
      child: Text(crowdLevel, style: TextStyle(color: crowdFg(crowdLevel), fontSize: 11, fontWeight: FontWeight.w800)),
    );
  }
}

class MissionCard extends StatelessWidget {
  final ParkMission mission;
  final String? zoneName;
  const MissionCard({super.key, required this.mission, this.zoneName});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final done = mission.isCompleted;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => showMissionPhotoSheet(context, mission, zoneName: zoneName, repo: context.read<ParkMissionRepository>()),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 50, height: 50,
                decoration: BoxDecoration(
                  color: done ? const Color(0xFFDCFCE7) : cs.secondaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(done ? Icons.check_circle_rounded : Icons.camera_alt_rounded, color: done ? const Color(0xFF16A34A) : cs.onSecondaryContainer, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(mission.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, decoration: done ? TextDecoration.lineThrough : null, color: done ? cs.onSurfaceVariant : cs.onSurface)),
                    const SizedBox(height: 4),
                    Text([if (zoneName != null) '📍 $zoneName', '+${mission.pointsReward} Pts'].join('  •  '), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: done ? cs.onSurfaceVariant : cs.primary)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: cs.outlineVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class ZoneCard extends StatelessWidget {
  final ParkZone zone;
  final bool selected;
  final VoidCallback? onTap;
  const ZoneCard({super.key, required this.zone, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: selected ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5), width: selected ? 2 : 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(width: 56, height: 56, decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)), child: Icon(categoryIcon(zone.category), color: cs.primary, size: 28)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(zone.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                    const SizedBox(height: 4),
                    Text(zone.scheduleLabel, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        CrowdLevelChip(crowdLevel: zone.crowdLevel),
                        const Spacer(),
                        Text('+${zone.visitPoints} Pts', style: TextStyle(color: cs.primary, fontWeight: FontWeight.w800, fontSize: 13)),
                      ],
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

void showZoneSheet(BuildContext context, ParkZone zone) {
  showModalBottomSheet<void>(
    context: context, 
    showDragHandle: true, 
    isScrollControlled: true,
    backgroundColor: Colors.transparent, // Agar latar belakang sheet transparan
    builder: (context) {
      return Container(
        // Beri background putih pada container pembungkus
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        // Constrain tinggi maksimal ke 50% layar agar tidak memanjang
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.5, 
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: ZoneCard(zone: zone),
        ),
      );
    },
  );
}