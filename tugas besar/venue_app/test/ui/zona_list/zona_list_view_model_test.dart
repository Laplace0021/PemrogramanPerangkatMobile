import 'package:flutter_test/flutter_test.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';
import 'package:wonderpass/ui/zona_list/zona_list_view_model.dart';

void main() {
  group('ZonaListViewModel', () {
    test('load() & setCategory() memfilter zona sesuai kategori', () async {
      final repo = ParkZoneRepository(const ParkFlowService());
      final vm = ZonaListViewModel(repo);

      await vm.load();

      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
      expect(vm.selectedCategory, 'Wahana');
      expect(vm.zones, isNotEmpty);
      expect(vm.zones.every((z) => z.category == 'Wahana'), isTrue);

      vm.setCategory('Kuliner');
      expect(vm.selectedCategory, 'Kuliner');
      expect(vm.selectedZoneId, isNull);
      expect(vm.zones.every((z) => z.category == 'Kuliner'), isTrue);
    });

    test('selectZone() memilih zona dan ikut berpindah kategori', () async {
      final repo = ParkZoneRepository(const ParkFlowService());
      final vm = ZonaListViewModel(repo);
      await vm.load();

      final paradeZone = vm.allZones.firstWhere((z) => z.category == 'Parade');
      vm.selectZone(paradeZone);

      expect(vm.selectedCategory, 'Parade');
      expect(vm.selectedZoneId, paradeZone.id);
    });
  });
}
