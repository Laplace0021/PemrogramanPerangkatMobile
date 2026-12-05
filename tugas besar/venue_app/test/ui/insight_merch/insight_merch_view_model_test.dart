import 'package:flutter_test/flutter_test.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';
import 'package:wonderpass/domain/models/park_insight.dart';
import 'package:wonderpass/ui/insight_merch/insight_merch_view_model.dart';

class FakeInsightRepository implements ParkInsightRepository {
  final List<ParkInsight> insights;
  final Exception? error;
  FakeInsightRepository({this.insights = const [], this.error});

  @override
  Future<List<ParkInsight>> getInsights() async {
    if (error != null) throw error!;
    return insights;
  }
}

const _analytic = ParkInsight(
  id: 'a1',
  title: 'Fantasyland Castle: Puncak Keramaian',
  summary: 'Ringkasan',
  type: 'Analitik',
  metricLabel: 'Padat 15:00',
  requiredPoints: 0,
);
const _welcome = ParkInsight(
  id: 'm0',
  title: 'First Visit Castle Pin',
  summary: 'Pin',
  type: 'Merch',
  metricLabel: '0 Poin (Welcome Merch)',
  requiredPoints: 0,
  emoji: '🏰',
);
const _tier = ParkInsight(
  id: 'm1',
  title: 'Mickey Ears Headband',
  summary: 'Headband',
  type: 'Merch',
  metricLabel: '50 Poin',
  requiredPoints: 50,
  emoji: '🐭',
);

void main() {
  group('InsightMerchViewModel', () {
    test('load() berhasil mengisi insights tanpa error', () async {
      final vm = InsightMerchViewModel(
        FakeInsightRepository(insights: const [_analytic, _welcome, _tier]),
      );

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.insights, hasLength(3));
      expect(vm.analyticsInsights.single.id, 'a1');
      expect(vm.merchInsights.any((m) => m.requiredPoints == 0), isTrue);
    });

    test('load() gagal mengisi error dan isLoading kembali false', () async {
      final vm = InsightMerchViewModel(
        FakeInsightRepository(error: Exception('boom')),
      );

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNotNull);
      expect(vm.error, contains('boom'));
      expect(vm.insights, isEmpty);
    });

    test('load() dengan zone & mission repository menghitung metrik keramaian dan progres misi', () async {
      const service = ParkFlowService();
      final insightRepo = ParkInsightRepository(service);
      final zoneRepo = ParkZoneRepository(service);
      final missionRepo = ParkMissionRepository(service);
      final vm = InsightMerchViewModel(insightRepo, zoneRepo, missionRepo);

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.zones, isNotEmpty);
      expect(vm.crowdedZones, isNotEmpty);
      expect(vm.lowCrowdZones, isNotEmpty);
      expect(vm.totalMissions, greaterThan(0));
      expect(vm.completedMissionsCount, 0);
      expect(vm.missionCompletionRate, 0);

      // Selesaikan 1 misi dan pastikan metrik ikut berubah reaktif
      final firstMission = vm.missions.first;
      missionRepo.toggleMission(firstMission.id);

      expect(vm.completedMissionsCount, 1);
      expect(vm.missionCompletionRate, greaterThan(0));
      expect(vm.completedCountForZone(firstMission.zoneId), 1);
      expect(vm.totalCountForZone(firstMission.zoneId), greaterThanOrEqualTo(1));

      vm.dispose();
    });
  });
}
