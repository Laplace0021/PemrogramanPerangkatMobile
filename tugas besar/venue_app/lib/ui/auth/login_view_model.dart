import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _auth;
  bool _isLoading = false;
  bool _disposed = false;
  String? _error;

  LoginViewModel(this._auth);

  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> submit(String username, String password) async {
    if (username.trim().isEmpty || password.isEmpty) {
      _error = 'Username dan password wajib diisi.';
      _notify();
      return;
    }
    _isLoading = true;
    _error = null;
    _notify();
    try {
      final ok = await _auth.login(username, password);
      if (!ok) _error = 'Username atau password salah.';
    } catch (e) {
      _error = 'Gagal masuk: $e';
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
