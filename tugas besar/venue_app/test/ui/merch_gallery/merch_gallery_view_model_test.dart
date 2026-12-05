import 'package:flutter_test/flutter_test.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';
import 'package:wonderpass/ui/merch_gallery/merch_gallery_view_model.dart';

void main() {
  group('MerchGalleryViewModel', () {
    test('load() mengisi merchItems dan unlockedCount bertambah saat poin cukup',
        () async {
      const service = ParkFlowService();
      final insightRepo = ParkInsightRepository(service);
      final missionRepo = ParkMissionRepository(service);
      final vm = MerchGalleryViewModel(insightRepo, missionRepo);

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.merchItems, isNotEmpty);
      expect(vm.totalEarnedPoints, 0);
      expect(vm.unlockedCount, 1);

      missionRepo.toggleMission('mission-2'); // +40
      missionRepo.toggleMission('mission-1'); // +30 -> 70
      expect(vm.totalEarnedPoints, 70);
      expect(vm.unlockedCount, 2);

      vm.dispose();
    });
  });
}
