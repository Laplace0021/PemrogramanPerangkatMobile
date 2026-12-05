import 'package:flutter/foundation.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/domain/models/park_zone.dart';

class ZonaListViewModel extends ChangeNotifier {
  final ParkZoneRepository _repository;

  bool _isLoading = false;
  String? _error;
  List<ParkZone> _allZones = [];
  String _selectedCategory = 'Wahana';
  String? _selectedZoneId;

  ZonaListViewModel(this._repository);

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ParkZone> get allZones => _allZones;
  String get selectedCategory => _selectedCategory;
  String? get selectedZoneId => _selectedZoneId;

  List<ParkZone> get zones =>
      _allZones.where((z) => z.category == _selectedCategory).toList();

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _allZones = await _repository.getZones();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _selectedZoneId = null;
    notifyListeners();
  }

  /// Memilih zona dari denah: ikut berpindah ke kategorinya.
  void selectZone(ParkZone zone) {
    _selectedCategory = zone.category;
    _selectedZoneId = zone.id;
    notifyListeners();
  }
}
