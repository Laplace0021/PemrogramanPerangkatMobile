import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import '../core/widgets/merch_gallery.dart';
import 'merch_gallery_view_model.dart';

class MerchGalleryScreen extends StatefulWidget {
  const MerchGalleryScreen({super.key});

  @override
  State<MerchGalleryScreen> createState() => _MerchGalleryScreenState();
}

class _MerchGalleryScreenState extends State<MerchGalleryScreen> {
  late MerchGalleryViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MerchGalleryViewModel(
      context.read<ParkInsightRepository>(),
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
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (_viewModel.isLoading) return const Center(child: CircularProgressIndicator());
            if (_viewModel.error != null) return Center(child: Text('Error: ${_viewModel.error}'));

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // AppBar Kustom dengan Badge Poin
                SliverAppBar(
                  pinned: true,
                  backgroundColor: cs.surface,
                  elevation: 0,
                  title: const Text(
                    'Merch Collection', 
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, color: Color(0xFF1A1A3E))
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 24),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A3E),
                            borderRadius: BorderRadius.circular(99),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF1A1A3E).withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.stars_rounded, color: Color(0xFFFFC107), size: 18),
                              const SizedBox(width: 8),
                              Text(
                                '${_viewModel.totalEarnedPoints}',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),

                // Banner Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [cs.primary, cs.primary.withValues(alpha: 0.8)], 
                          begin: Alignment.topLeft, 
                          end: Alignment.bottomRight
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                            child: const Icon(Icons.redeem, color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Unlock the Magic', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                                const SizedBox(height: 4),
                                Text(
                                  '${_viewModel.unlockedCount} of ${_viewModel.merchItems.length} exclusive items collected.', 
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13, fontWeight: FontWeight.w500)
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Grid Merch
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverToBoxAdapter(
                    child: MerchGalleryGrid(
                      items: _viewModel.merchItems,
                      userPoints: _viewModel.totalEarnedPoints, // Ini akan sinkron dengan ViewModel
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