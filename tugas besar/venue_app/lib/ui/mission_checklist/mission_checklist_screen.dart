import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import '../core/widgets/shared_widgets.dart';
import 'mission_checklist_view_model.dart';

class MissionChecklistScreen extends StatefulWidget {
  const MissionChecklistScreen({super.key});

  @override
  State<MissionChecklistScreen> createState() => _MissionChecklistScreenState();
}

class _MissionChecklistScreenState extends State<MissionChecklistScreen> {
  late MissionChecklistViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MissionChecklistViewModel(
      context.read<ParkMissionRepository>(),
      context.read<ParkZoneRepository>(),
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
        title: const Text('Your Missions'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (_viewModel.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (_viewModel.error != null) {
              return Center(child: Text('Error: ${_viewModel.error}'));
            }
            final total = _viewModel.total;
            final done = _viewModel.doneCount;
            final progress = total > 0 ? done / total : 0.0;

            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              children: [
                // ── HERO PROGRESS CARD ─────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total Progress', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 14, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 4),
                              Text('$done of $total Done', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: cs.primaryContainer, borderRadius: BorderRadius.circular(12)),
                            child: Text('${_viewModel.totalEarnedPoints} Pts', style: TextStyle(color: cs.onPrimaryContainer, fontWeight: FontWeight.w800, fontSize: 14)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 12,
                          backgroundColor: cs.surfaceContainerHighest,
                          valueColor: AlwaysStoppedAnimation<Color>(cs.primary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // ── INCOMPLETE MISSIONS ────────────────────────────────
                if (_viewModel.incompleteMissions.isNotEmpty) ...[
                  _buildSectionHeader(context, 'In Progress', _viewModel.incompleteMissions.length),
                  for (final m in _viewModel.incompleteMissions)
                    MissionCard(mission: m, zoneName: _viewModel.zoneName(m.zoneId)),
                  const SizedBox(height: 24),
                ],

                // ── COMPLETED MISSIONS ─────────────────────────────────
                if (_viewModel.completedMissions.isNotEmpty) ...[
                  _buildSectionHeader(context, 'Completed', _viewModel.completedMissions.length),
                  for (final m in _viewModel.completedMissions)
                    MissionCard(mission: m, zoneName: _viewModel.zoneName(m.zoneId)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, int count) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: cs.surfaceContainerHighest, borderRadius: BorderRadius.circular(99)),
            child: Text('$count', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: cs.onSurfaceVariant)),
          ),
        ],
      ),
    );
  }
}