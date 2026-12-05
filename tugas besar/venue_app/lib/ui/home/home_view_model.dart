import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/domain/models/park_zone.dart';
import 'package:wonderpass/domain/models/park_mission.dart';
import 'package:wonderpass/domain/models/park_insight.dart';

class HomeViewModel extends ChangeNotifier {
  final ParkZoneRepository _zoneRepository;
  final ParkMissionRepository _missionRepository;
  final ParkInsightRepository _insightRepository;

  bool _isLoading = false;
  String? _error;
  List<ParkZone> _zones = [];
  List<ParkInsight> _insights = [];

  HomeViewModel(
    this._zoneRepository,
    this._missionRepository,
    this._insightRepository,
  ) {
    // Terus perbarui saat misi berubah (mis. foto dikirim dari tab Misi).
    _missionRepository.addListener(notifyListeners);
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ParkZone> get zones => _zones;

  /// Hanya 3 misi belum selesai teratas.
  List<ParkMission> get topMissions =>
      _missionRepository.incompleteMissions.take(3).toList();
  int get incompleteCount => _missionRepository.incompleteCount;
  int get totalEarnedPoints => _missionRepository.totalEarnedPoints;

  List<ParkInsight> get merchItems => (_insights.where((i) => i.isMerch).toList()
    ..sort((a, b) => a.requiredPoints.compareTo(b.requiredPoints)));

  int get unlockedMerchCount =>
      merchItems.where((m) => m.requiredPoints <= totalEarnedPoints).length;

  /// Merch berikutnya yang belum terbuka; null bila semua terbuka.
  ParkInsight? get nextMerch {
    for (final m in merchItems) {
      if (m.requiredPoints > totalEarnedPoints) return m;
    }
    return null;
  }

  String zoneName(String zoneId) {
    for (final z in _zones) {
      if (z.id == zoneId) return z.name;
    }
    return zoneId;
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _zones = await _zoneRepository.getZones();
      _insights = await _insightRepository.getInsights();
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
