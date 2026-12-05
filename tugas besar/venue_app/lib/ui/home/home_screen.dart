import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/domain/models/park_insight.dart';
import 'package:wonderpass/domain/models/park_mission.dart';
import '../core/widgets/floor_map.dart';
import '../core/widgets/merch_gallery.dart';
import '../core/widgets/shared_widgets.dart';
import '../core/widgets/mission_photo_sheet.dart'; // <--- ADD THIS LINE
import 'home_view_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel(
      context.read<ParkZoneRepository>(),
      context.read<ParkMissionRepository>(),
      context.read<ParkInsightRepository>(),
    );
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _logout() {
    context.read<ParkMissionRepository>().reset();
    context.read<AuthRepository>().logout();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final user = context.watch<AuthRepository>().currentUser;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (_viewModel.isLoading) return const Center(child: CircularProgressIndicator());
            if (_viewModel.error != null) return Center(child: Text('Error: ${_viewModel.error}'));

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome back,', style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                            Text('${user?.name ?? 'Guest'} 👋', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                          ],
                        ),
                        const Spacer(),
                        PopupMenuButton<String>(
                          onSelected: (_) => _logout(),
                          offset: const Offset(0, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          itemBuilder: (_) => [
                            PopupMenuItem(enabled: false, child: Text(user?.isAdmin == true ? 'Cast Admin' : 'Visitor')),
                            const PopupMenuDivider(),
                            const PopupMenuItem(value: 'logout', child: Row(children: [Icon(Icons.logout, size: 18, color: Colors.red), SizedBox(width: 8), Text('Logout', style: TextStyle(color: Colors.red))])),
                          ],
                          child: Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(
                              color: cs.primary, shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: cs.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: Center(child: Text(user?.name.substring(0,1).toUpperCase() ?? '?', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20))),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _HeroDashboardCard(points: _viewModel.totalEarnedPoints, nextMerch: _viewModel.nextMerch),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Next Mission', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                        Text('${_viewModel.incompleteCount} left', style: TextStyle(color: cs.primary, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _viewModel.topMissions.isEmpty
                        ? Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(24)), child: const Text('All missions complete! 🎉', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF16A34A), fontSize: 16)))
                        : _FocusMissionCard(mission: _viewModel.topMissions.first, zoneName: _viewModel.zoneName(_viewModel.topMissions.first.zoneId)),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Merch Drops', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                        Text('${_viewModel.unlockedMerchCount}/${_viewModel.merchItems.length} unlocked', style: TextStyle(color: cs.primary, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 190,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _viewModel.merchItems.length,
                      itemBuilder: (context, i) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _HorizontalMerchCard(item: _viewModel.merchItems[i], userPoints: _viewModel.totalEarnedPoints),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                    child: const Text('Park Map', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5))),
                      child: FloorMap(zones: _viewModel.zones, onZoneTap: (z) => showZoneSheet(context, z)),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HeroDashboardCard extends StatelessWidget {
  final int points;
  final ParkInsight? nextMerch;
  const _HeroDashboardCard({required this.points, required this.nextMerch});

  @override
  Widget build(BuildContext context) {
    final target = nextMerch?.requiredPoints ?? points;
    final progress = target == 0 ? 1.0 : (points / target).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A1A3E), Color(0xFF312E81)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: const Color(0xFF1A1A3E).withValues(alpha: 0.4), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(99)),
                  child: const Text('MAGIC POINTS', style: TextStyle(color: Color(0xFFFFC107), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                ),
                const SizedBox(height: 16),
                Text('$points', style: const TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w900, height: 1)),
                const SizedBox(height: 8),
                Text(nextMerch == null ? 'All rewards unlocked!' : '${nextMerch!.requiredPoints - points} pts to next merch', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          SizedBox(
            width: 80, height: 80,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(value: progress, strokeWidth: 8, backgroundColor: Colors.white.withValues(alpha: 0.1), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFC107)), strokeCap: StrokeCap.round),
                Center(child: Text('${(progress * 100).toInt()}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FocusMissionCard extends StatelessWidget {
  final ParkMission mission;
  final String zoneName;
  const _FocusMissionCard({required this.mission, required this.zoneName});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => showMissionPhotoSheet(context, mission, zoneName: zoneName, repo: context.read<ParkMissionRepository>()),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(99)),
                    child: Text('+${mission.pointsReward} Points', style: TextStyle(color: cs.primary, fontSize: 12, fontWeight: FontWeight.w800)),
                  ),
                  const Spacer(),
                  Icon(Icons.location_on, size: 14, color: cs.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(zoneName, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 12),
              Text(mission.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(mission.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => showMissionPhotoSheet(context, mission, zoneName: zoneName, repo: context.read<ParkMissionRepository>()),
                  icon: const Icon(Icons.camera_alt_outlined, size: 20),
                  label: const Text('Take Photo Proof'),
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _HorizontalMerchCard extends StatelessWidget {
  final ParkInsight item;
  final int userPoints;
  const _HorizontalMerchCard({required this.item, required this.userPoints});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final unlocked = userPoints >= item.requiredPoints;

    return InkWell(
      onTap: () => showMerchSheet(context, item, userPoints),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 145, // Sedikit lebih lebar
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: unlocked ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5), width: unlocked ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: unlocked ? cs.primary.withValues(alpha: 0.05) : cs.surfaceContainerHighest, borderRadius: const BorderRadius.vertical(top: Radius.circular(19))),
                child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 48))),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // UBAH BAGIAN INI: maxLines jadi 2 dan beri tinggi fix
                  SizedBox(
                    height: 36, 
                    child: Text(
                      item.title, 
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis, 
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, height: 1.2)
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(unlocked ? Icons.check_circle : Icons.lock, size: 14, color: unlocked ? cs.primary : cs.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text('${item.requiredPoints} Pts', style: TextStyle(fontSize: 12, color: unlocked ? cs.primary : cs.onSurfaceVariant, fontWeight: FontWeight.w700)),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
