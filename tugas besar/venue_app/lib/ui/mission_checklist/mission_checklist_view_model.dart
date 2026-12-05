import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/domain/models/park_mission.dart';

class MissionChecklistViewModel extends ChangeNotifier {
  final ParkMissionRepository _missionRepository;
  final ParkZoneRepository _zoneRepository;

  bool _isLoading = false;
  String? _error;
  Map<String, String> _zoneNames = {};

  MissionChecklistViewModel(this._missionRepository, this._zoneRepository) {
    _missionRepository.addListener(notifyListeners);
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  int get total => _missionRepository.missions.length;
  int get doneCount => _missionRepository.completedMissions.length;
  int get totalEarnedPoints => _missionRepository.totalEarnedPoints;
  List<ParkMission> get incompleteMissions =>
      _missionRepository.incompleteMissions;
  List<ParkMission> get completedMissions =>
      _missionRepository.completedMissions;

  String? zoneName(String zoneId) => _zoneNames[zoneId];

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final zones = await _zoneRepository.getZones();
      _zoneNames = {for (final z in zones) z.id: z.name};
      await _missionRepository.loadMissions();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _missionRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
