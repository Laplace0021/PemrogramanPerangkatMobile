import 'package:wonderpass/domain/models/park_zone.dart';
import '../services/park_flow_service.dart';

class ParkZoneRepository {
  final ParkFlowService _service;
  List<ParkZone>? _cache;

  ParkZoneRepository(this._service);

  Future<List<ParkZone>> getZones() async {
    _cache ??= await _service.fetchZones();
    return _cache!;
  }

  Future<List<ParkZone>> getZonesByCategory(String category) async {
    final zones = await getZones();
    return zones.where((z) => z.category == category).toList();
  }
}
