import 'package:flutter_test/flutter_test.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';
import 'package:wonderpass/ui/home/home_view_model.dart';

void main() {
  group('HomeViewModel', () {
    test('load() mengisi zones, topMissions (maks 3), dan merch summary',
        () async {
      const service = ParkFlowService();
      final zoneRepo = ParkZoneRepository(service);
      final missionRepo = ParkMissionRepository(service);
      final insightRepo = ParkInsightRepository(service);
      final vm = HomeViewModel(zoneRepo, missionRepo, insightRepo);

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.zones, isNotEmpty);
      expect(vm.topMissions, hasLength(3));
      expect(vm.totalEarnedPoints, 0);
      expect(vm.unlockedMerchCount, 1); // Welcome merch 0 poin
      expect(vm.nextMerch?.requiredPoints, 50);
      expect(vm.zoneName('zone-1'), 'Fantasyland Castle');

      // Centang 2 misi (>= 50 poin) dan cek pembaruan reaktif
      missionRepo.toggleMission('mission-1'); // +30
      missionRepo.toggleMission('mission-2'); // +40 -> total 70
      expect(vm.totalEarnedPoints, 70);
      expect(vm.unlockedMerchCount, 2);
      expect(vm.nextMerch?.requiredPoints, 100);

      vm.dispose();
    });
  });
}
