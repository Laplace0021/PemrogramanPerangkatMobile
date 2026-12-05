import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import '../core/widgets/floor_map.dart';
import '../core/widgets/shared_widgets.dart';
import 'zona_list_view_model.dart';

class ZonaListScreen extends StatefulWidget {
  const ZonaListScreen({super.key});

  @override
  State<ZonaListScreen> createState() => _ZonaListScreenState();
}

class _ZonaListScreenState extends State<ZonaListScreen> {
  late ZonaListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ZonaListViewModel(context.read<ParkZoneRepository>());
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
        title: const Text('Explore Lands'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (_viewModel.isLoading) return const Center(child: CircularProgressIndicator());
            if (_viewModel.error != null) return Center(child: Text('Error: ${_viewModel.error}'));

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Map Container
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 20, offset: const Offset(0, 10))
                        ],
                      ),
                      child: FloorMap(
                        zones: _viewModel.allZones,
                        selectedZoneId: _viewModel.selectedZoneId,
                        onZoneTap: _viewModel.selectZone,
                      ),
                    ),
                  ),
                ),

                // Category Selector (Now a normal sliver, no more sticky crash)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'Wahana', label: Text('Rides'), icon: Icon(Icons.castle, size: 12)),
                        ButtonSegment(value: 'Parade', label: Text('Parade'), icon: Icon(Icons.celebration, size: 12)),
                        ButtonSegment(value: 'Kuliner', label: Text('Food'), icon: Icon(Icons.icecream, size: 12)),
                      ],
                      selected: {_viewModel.selectedCategory},
                      onSelectionChanged: (s) => _viewModel.setCategory(s.first),
                      style: SegmentedButton.styleFrom(
                        backgroundColor: Colors.white,
                        selectedBackgroundColor: cs.primary,
                        selectedForegroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),

                // Zone List
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                  sliver: _viewModel.zones.isEmpty
                      ? const SliverToBoxAdapter(child: Center(child: Text('No lands found in this category.')))
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final z = _viewModel.zones[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: ZoneCard(
                                  zone: z,
                                  selected: z.id == _viewModel.selectedZoneId,
                                  onTap: () => _viewModel.selectZone(z),
                                ),
                              );
                            },
                            childCount: _viewModel.zones.length,
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}