import 'package:wonderpass/domain/models/park_insight.dart';
import '../services/park_flow_service.dart';

class ParkInsightRepository {
  final ParkFlowService _service;
  List<ParkInsight>? _cache;

  ParkInsightRepository(this._service);

  Future<List<ParkInsight>> getInsights() async {
    _cache ??= await _service.fetchInsights();
    return _cache!;
  }
}
