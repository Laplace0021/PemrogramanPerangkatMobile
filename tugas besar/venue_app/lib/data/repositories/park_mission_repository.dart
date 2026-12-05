import 'package:flutter/foundation.dart';
import 'package:wonderpass/domain/models/park_mission.dart';
import '../services/park_flow_service.dart';

class ParkMissionRepository extends ChangeNotifier {
  final ParkFlowService _service;
  List<ParkMission> _missions = [];
  bool _isLoaded = false;
  Future<void>? _inflight;

  ParkMissionRepository(this._service);

  List<ParkMission> get missions => List.unmodifiable(_missions);

  List<ParkMission> get incompleteMissions =>
      _missions.where((m) => !m.isCompleted).toList();

  List<ParkMission> get completedMissions =>
      _missions.where((m) => m.isCompleted).toList();

  int get incompleteCount => incompleteMissions.length;

  int get totalEarnedPoints =>
      completedMissions.fold(0, (sum, m) => sum + m.pointsReward);

  /// Memuat misi sekali; panggilan berikutnya memakai cache kecuali [force].
  Future<void> loadMissions({bool force = false}) {
    if (_isLoaded && !force) return Future<void>.value();
    return _inflight ??= _fetch().whenComplete(() => _inflight = null);
  }

  Future<void> _fetch() async {
    _missions = await _service.fetchMissions();
    _isLoaded = true;
    notifyListeners();
  }

  /// Menyelesaikan misi dengan bukti foto ([photoPath]).
  Future<void> submitMissionPhoto(String missionId, String photoPath) async {
    _update(
      missionId,
      (m) => m.copyWith(isCompleted: true, photoPath: photoPath),
    );
    notifyListeners(); 
  }

  /// Membalik status misi. Membatalkan misi juga menghapus bukti fotonya.
  void toggleMission(String missionId) {
    _update(
      missionId,
      (m) => m.isCompleted
          ? m.copyWith(isCompleted: false, clearPhoto: true)
          : m.copyWith(isCompleted: true),
    );
  }

  /// Mengosongkan cache (dipakai saat logout).
  void reset() {
    _missions = [];
    _isLoaded = false;
    notifyListeners();
  }

  void _update(String id, ParkMission Function(ParkMission) change) {
    final index = _missions.indexWhere((m) => m.id == id);
    if (index == -1) return;
    _missions = List.of(_missions)..[index] = change(_missions[index]);
    notifyListeners();
  }
}
