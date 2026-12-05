import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/domain/models/park_insight.dart';
import 'package:wonderpass/domain/models/park_mission.dart';
import 'package:wonderpass/domain/models/park_zone.dart';

class InsightMerchViewModel extends ChangeNotifier {
  final ParkInsightRepository _insightRepository;
  final ParkZoneRepository? _zoneRepository;
  final ParkMissionRepository? _missionRepository;

  bool _isLoading = false;
  String? _error;
  List<ParkInsight> _insights = [];
  List<ParkZone> _zones = [];

  InsightMerchViewModel(
    this._insightRepository, [
    this._zoneRepository,
    this._missionRepository,
  ]) {
    _missionRepository?.addListener(notifyListeners);
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ParkInsight> get insights => _insights;
  List<ParkInsight> get analyticsInsights =>
      _insights.where((i) => i.type == 'Analitik').toList();
  List<ParkInsight> get merchInsights =>
      _insights.where((i) => i.type == 'Merch').toList();

  List<ParkZone> get zones => _zones;
  List<ParkZone> get crowdedZones =>
      _zones.where((z) => z.crowdLevel == 'Padat').toList();
  List<ParkZone> get lowCrowdZones =>
      _zones.where((z) => z.crowdLevel == 'Rendah').toList();

  List<ParkMission> get missions => _missionRepository?.missions ?? const [];
  int get totalMissions => missions.length;
  int get completedMissionsCount =>
      _missionRepository?.completedMissions.length ?? 0;

  double get missionCompletionRate =>
      totalMissions == 0 ? 0 : (completedMissionsCount / totalMissions) * 100;

  int completedCountForZone(String zoneId) =>
      missions.where((m) => m.zoneId == zoneId && m.isCompleted).length;

  int totalCountForZone(String zoneId) =>
      missions.where((m) => m.zoneId == zoneId).length;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _insights = await _insightRepository.getInsights();
      if (_zoneRepository != null) {
        _zones = await _zoneRepository.getZones();
      }
      if (_missionRepository != null) {
        await _missionRepository.loadMissions();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _missionRepository?.removeListener(notifyListeners);
    super.dispose();
  }
}
