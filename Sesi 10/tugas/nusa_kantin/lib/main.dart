import 'package:flutter/material.dart';

import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

/// Root widget for the NusaKantin responsive campus canteen application.
class NusaKantinApp extends StatelessWidget {
  const NusaKantinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD84315),
        ),
      ),
      home: const MainShell(),
    );
  }
}

/// Adaptive navigation shell switching between [NavigationBar] on compact
/// screens and [NavigationRail] on medium/expanded screens.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final MenuViewModel _viewModel = MenuViewModel();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final windowSize = getWindowSizeClass(context);
    // Pakai rail hanya jika lebar cukup DAN tinggi memadai, agar tidak
    // overflow saat jendela dipendekkan (mis. HP landscape sangat pendek).
    final useRail = windowSize != WindowSizeClass.compact && size.height >= 260;
    // Rail melebar hanya di layar benar-benar lebar agar tidak memakan ruang.
    final extendedRail = size.width >= 1080;

    final pages = [
      MenuScreen(viewModel: _viewModel),
      PesananScreen(viewModel: _viewModel),
    ];

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final itemCount = _viewModel.totalItemCount;
        final pesananIcon = Badge.count(
          count: itemCount,
          isLabelVisible: itemCount > 0,
          child: const Icon(Icons.receipt_long_outlined),
        );
        final pesananSelectedIcon = Badge.count(
          count: itemCount,
          isLabelVisible: itemCount > 0,
          child: const Icon(Icons.receipt_long),
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(
              _selectedIndex == 0 ? 'NusaKantin — Menu' : 'NusaKantin — Pesanan',
            ),
          ),
          body: useRail
              ? Row(
                  children: [
                    SafeArea(
                      child: NavigationRail(
                        selectedIndex: _selectedIndex,
                        extended: extendedRail,
                        onDestinationSelected: (index) {
                          setState(() => _selectedIndex = index);
                        },
                        labelType: extendedRail
                            ? NavigationRailLabelType.none
                            : NavigationRailLabelType.all,
                        destinations: [
                          const NavigationRailDestination(
                            icon: Icon(Icons.restaurant_menu_outlined),
                            selectedIcon: Icon(Icons.restaurant_menu),
                            label: Text('Menu'),
                          ),
                          NavigationRailDestination(
                            icon: pesananIcon,
                            selectedIcon: pesananSelectedIcon,
                            label: const Text('Pesanan'),
                          ),
                        ],
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: pages[_selectedIndex]),
                  ],
                )
              : pages[_selectedIndex],
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.restaurant_menu_outlined),
                      selectedIcon: Icon(Icons.restaurant_menu),
                      label: 'Menu',
                    ),
                    NavigationDestination(
                      icon: pesananIcon,
                      selectedIcon: pesananSelectedIcon,
                      label: 'Pesanan',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
