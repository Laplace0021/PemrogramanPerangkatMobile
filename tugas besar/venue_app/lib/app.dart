import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';
import 'package:wonderpass/ui/auth/login_screen.dart';
import 'package:wonderpass/ui/core/shell/app_shell.dart';

class ParkFlowApp extends StatelessWidget {
  const ParkFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema Disneyland: Royal Castle Blue & Magic Gold.
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E3A8A),
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color(0xFF1D4ED8),
      primaryContainer: const Color(0xFF3B82F6),
      onPrimaryContainer: Colors.white,
      secondary: const Color(0xFFD97706),
      secondaryContainer: const Color(0xFFFEF3C7),
      onSecondaryContainer: const Color(0xFF92400E),
      surface: const Color(0xFFF6F8FF),
      onSurface: const Color(0xFF0F172A),
      onSurfaceVariant: const Color(0xFF475569),
      outlineVariant: const Color(0xFFCBD5E1),
    );

    return MaterialApp(
      title: 'wonderpass · Disneyland',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
          bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400),
          bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400),
          bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400),
          labelMedium: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),
          labelSmall: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600),
          labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        navigationBarTheme: NavigationBarThemeData(
          elevation: 2,
          height: 72,
          labelTextStyle: WidgetStateProperty.all(
            GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: Consumer<AuthRepository>(
        builder: (context, auth, _) =>
            auth.isLoggedIn ? const AppShell() : const LoginScreen(),
      ),
    );
  }
}
