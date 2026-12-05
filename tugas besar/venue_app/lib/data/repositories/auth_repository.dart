import 'package:flutter/foundation.dart';
import 'package:wonderpass/domain/models/app_user.dart';
import '../services/park_flow_service.dart';

class AuthRepository extends ChangeNotifier {
  final ParkFlowService _service;
  AppUser? _currentUser;

  AuthRepository(this._service);

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  /// True bila login berhasil.
  Future<bool> login(String username, String password) async {
    final user = await _service.authenticate(username, password);
    if (user == null) return false;
    _currentUser = user;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
