import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:park_flow/data/repositories/auth_repository.dart';
import 'login_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginViewModel _viewModel;
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _viewModel = LoginViewModel(context.read<AuthRepository>());
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() => _viewModel.submit(_userCtrl.text, _passCtrl.text);
  void _fill(String user, String pass) { _userCtrl.text = user; _passCtrl.text = pass; }
  Widget _buildDemoChip({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(99),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1), // Background transparan
        borderRadius: BorderRadius.circular(99),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: const Color(0xFFFFC107)), // Ikon Emas
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white, // Paksa teks jadi putih
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A3E), // Deep night blue
      body: Stack(
        children: [
          Positioned(
            top: -100, right: -50,
            child: Container(width: 300, height: 300, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFFC107).withValues(alpha: 0.15))),
          ),
          Positioned(
            bottom: -50, left: -100,
            child: Container(width: 400, height: 400, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF312E81).withValues(alpha: 0.5))),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), shape: BoxShape.circle, border: Border.all(color: Colors.white.withValues(alpha: 0.2))),
                      child: const Text('🏰', style: TextStyle(fontSize: 48)),
                    ),
                    const SizedBox(height: 24),
                    Text('Trove', // Atau nama aplikasi pilihan Anda
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                            fontSize: 40)),
                    const SizedBox(height: 6),
                    Text('Discover the magic of Disneyland', 
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFFFFC107), // Warna emas
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                            fontSize: 15)),
                    const SizedBox(height: 20),
                    // Frosted Glass Form Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: ListenableBuilder(
                        listenable: _viewModel,
                        builder: (context, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text('Sign In', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                              const SizedBox(height: 24),
                              TextField(
                                controller: _userCtrl,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  labelText: 'Username',
                                  labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
                                  prefixIcon: Icon(Icons.person_outline, color: Colors.white.withValues(alpha: 0.7)),
                                  filled: true,
                                  fillColor: Colors.white.withValues(alpha: 0.05),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
                                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFFFC107), width: 2)),
                                ),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _passCtrl,
                                obscureText: _obscure,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
                                  prefixIcon: Icon(Icons.lock_outline, color: Colors.white.withValues(alpha: 0.7)),
                                  suffixIcon: IconButton(
                                    icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: Colors.white.withValues(alpha: 0.7)),
                                    onPressed: () => setState(() => _obscure = !_obscure),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withValues(alpha: 0.05),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
                                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFFFC107), width: 2)),
                                ),
                              ),
                              if (_viewModel.error != null) ...[
                                const SizedBox(height: 16),
                                Text(_viewModel.error!, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                              ],
                              const SizedBox(height: 24),
                              FilledButton(
                                onPressed: _viewModel.isLoading ? null : _submit,
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFC107),
                                  foregroundColor: const Color(0xFF1A1A3E),
                                  minimumSize: const Size.fromHeight(56),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                ),
                                child: _viewModel.isLoading 
                                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFF1A1A3E)))
                                  : const Text('Masuk'),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text('Demo Accounts', style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildDemoChip(
                          icon: Icons.person,
                          label: 'rina',
                          onTap: () => _fill('rina', 'user123'),
                        ),
                        _buildDemoChip(
                          icon: Icons.admin_panel_settings,
                          label: 'admin',
                          onTap: () => _fill('admin', 'admin123'),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}