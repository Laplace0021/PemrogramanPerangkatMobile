import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/domain/models/park_insight.dart';

class MerchGalleryViewModel extends ChangeNotifier {
  final ParkInsightRepository _insightRepository;
  final ParkMissionRepository _missionRepository;

  bool _isLoading = false;
  String? _error;
  List<ParkInsight> _merchItems = [];

  MerchGalleryViewModel(this._insightRepository, this._missionRepository) {
    // Daftarkan listener saat view model dibuat
    _missionRepository.addListener(_onMissionChanged);
  }

  void _onMissionChanged() {
    // Setiap kali misi diselesaikan (poin bertambah), paksa UI untuk update
    notifyListeners();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ParkInsight> get merchItems => _merchItems;
  
  // Ambil langsung dari repositori, jangan simpan salinan (copy) di sini
  int get totalEarnedPoints => _missionRepository.totalEarnedPoints; 
  
  int get unlockedCount =>
      _merchItems.where((m) => m.requiredPoints <= totalEarnedPoints).length;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final all = await _insightRepository.getInsights();
      _merchItems = all.where((i) => i.isMerch).toList()
        ..sort((a, b) => a.requiredPoints.compareTo(b.requiredPoints));
      
      // Load misi di sini untuk memastikan poin terbaru ditarik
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
    _missionRepository.removeListener(_onMissionChanged);
    super.dispose();
  }
}