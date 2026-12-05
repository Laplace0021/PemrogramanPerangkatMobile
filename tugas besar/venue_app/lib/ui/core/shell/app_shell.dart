import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/ui/home/home_screen.dart';
import 'package:wonderpass/ui/zona_list/zona_list_screen.dart';
import 'package:wonderpass/ui/mission_checklist/mission_checklist_screen.dart';
import 'package:wonderpass/ui/merch_gallery/merch_gallery_screen.dart';
import 'package:wonderpass/ui/insight_merch/insight_merch_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.watch<AuthRepository>().isAdmin;
    final missionRepo = context.watch<ParkMissionRepository>();
    final colorScheme = Theme.of(context).colorScheme;
    final badge = missionRepo.incompleteCount;

    final screens = <Widget>[
      const HomeScreen(),
      const ZonaListScreen(),
      const MissionChecklistScreen(),
      const MerchGalleryScreen(),
      if (isAdmin) const InsightMerchScreen(),
    ];
    final index = _selectedIndex.clamp(0, screens.length - 1);

    return Scaffold(
      body: IndexedStack(index: index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.12),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Denah',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: badge > 0,
              label: Text('$badge'),
              child: const Icon(Icons.photo_camera_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: badge > 0,
              label: Text('$badge'),
              child: const Icon(Icons.photo_camera),
            ),
            label: 'Misi',
          ),
          const NavigationDestination(
            icon: Icon(Icons.redeem_outlined),
            selectedIcon: Icon(Icons.redeem),
            label: 'Merch',
          ),
          if (isAdmin)
            const NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(Icons.analytics),
              label: 'Insight',
            ),
        ],
      ),
    );
  }
}
