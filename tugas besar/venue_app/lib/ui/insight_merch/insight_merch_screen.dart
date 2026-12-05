import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/domain/models/park_insight.dart';
import 'package:wonderpass/domain/models/park_zone.dart';
import '../core/widgets/shared_widgets.dart';
import 'insight_merch_view_model.dart';

class InsightMerchScreen extends StatefulWidget {
  const InsightMerchScreen({super.key});

  @override
  State<InsightMerchScreen> createState() => _InsightMerchScreenState();
}

class _InsightMerchScreenState extends State<InsightMerchScreen> {
  late InsightMerchViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = InsightMerchViewModel(
      context.read<ParkInsightRepository>(),
      context.read<ParkZoneRepository>(),
      context.read<ParkMissionRepository>(),
    );
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: const Text('Operations Center'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: Center(
              child: Chip(
                avatar: const Icon(Icons.admin_panel_settings, size: 16),
                label: const Text('Admin'),
                backgroundColor: cs.primary.withValues(alpha: 0.1),
                side: BorderSide.none,
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (_viewModel.isLoading) return const Center(child: CircularProgressIndicator());
            if (_viewModel.error != null) return Center(child: Text('Error: ${_viewModel.error}'));

            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              children: [
                // KPI Grid
                Row(
                  children: [
                    Expanded(child: _KpiCard(label: 'Crowded', value: '${_viewModel.crowdedZones.length}', color: const Color(0xFFDC2626), icon: Icons.warning_rounded)),
                    const SizedBox(width: 12),
                    Expanded(child: _KpiCard(label: 'Quiet', value: '${_viewModel.lowCrowdZones.length}', color: const Color(0xFF16A34A), icon: Icons.eco_rounded)),
                    const SizedBox(width: 12),
                    Expanded(child: _KpiCard(label: 'Missions', value: '${_viewModel.missionCompletionRate.toStringAsFixed(0)}%', color: cs.primary, icon: Icons.flag_rounded)),
                  ],
                ),
                const SizedBox(height: 32),

                if (_viewModel.crowdedZones.isNotEmpty && _viewModel.lowCrowdZones.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFFED7AA)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.lightbulb_rounded, color: Color(0xFFEA580C), size: 28),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Dispersion Suggestion', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF9A3412))),
                              const SizedBox(height: 6),
                              Text('Heavy traffic at ${_viewModel.crowdedZones.map((z) => z.name).join(", ")}. Recommend directing guests to ${_viewModel.lowCrowdZones.map((z) => z.name).join(", ")}.', style: const TextStyle(fontSize: 13, color: Color(0xFF9A3412), height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],

                // Zone Analytics
                const Text('Land Traffic', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 16),
                for (final z in _viewModel.zones)
                  _ZoneTrafficRow(zone: z, completed: _viewModel.completedCountForZone(z.id), total: _viewModel.totalCountForZone(z.id)),

                if (_viewModel.analyticsInsights.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const Text('Insight Pergerakan Pengunjung', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  for (final insight in _viewModel.analyticsInsights)
                    _InsightInfoCard(insight: insight),
                ],

                if (_viewModel.merchInsights.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const Text('Tier Merchandise Tersedia', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  for (final merch in _viewModel.merchInsights)
                    _InsightInfoCard(insight: merch),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _InsightInfoCard extends StatelessWidget {
  final ParkInsight insight;
  const _InsightInfoCard({required this.insight});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isMerch = insight.isMerch;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (isMerch) ...[
                Text(insight.emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  insight.title,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isMerch ? cs.secondaryContainer : cs.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  insight.metricLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isMerch ? cs.onSecondaryContainer : cs.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            insight.summary,
            style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _KpiCard({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 12),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ZoneTrafficRow extends StatelessWidget {
  final ParkZone zone;
  final int completed;
  final int total;
  const _ZoneTrafficRow({required this.zone, required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: cs.surfaceContainerHighest, borderRadius: BorderRadius.circular(14)),
            child: Icon(categoryIcon(zone.category), color: cs.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(zone.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 4),
                Text('Missions: $completed / $total', style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          CrowdLevelChip(crowdLevel: zone.crowdLevel),
        ],
      ),
    );
  }
}