import 'package:flutter_test/flutter_test.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';

void main() {
  group('ParkMissionRepository', () {
    late ParkMissionRepository repo;

    setUp(() async {
      repo = ParkMissionRepository(const ParkFlowService());
      await repo.loadMissions();
    });

    test('semua misi belum selesai di awal', () {
      expect(repo.missions, isNotEmpty);
      expect(repo.incompleteCount, repo.missions.length);
      expect(repo.totalEarnedPoints, 0);
    });

    test('submitMissionPhoto menyelesaikan misi dan menambah poin', () {
      final m = repo.missions.first;
      repo.submitMissionPhoto(m.id, 'mock://kamera/1');

      expect(repo.completedMissions.single.photoPath, 'mock://kamera/1');
      expect(repo.totalEarnedPoints, m.pointsReward);
      expect(repo.incompleteCount, repo.missions.length - 1);
    });

    test('toggleMission membatalkan misi dan menghapus foto', () {
      final m = repo.missions.first;
      repo.submitMissionPhoto(m.id, 'mock://galeri/2');
      repo.toggleMission(m.id);

      expect(repo.completedMissions, isEmpty);
      expect(repo.missions.first.photoPath, isNull);
      expect(repo.totalEarnedPoints, 0);
    });
  });

  group('AuthRepository', () {
    test('login pengunjung berhasil dan bukan admin', () async {
      final auth = AuthRepository(const ParkFlowService());
      final ok = await auth.login('rina', 'user123');

      expect(ok, isTrue);
      expect(auth.isLoggedIn, isTrue);
      expect(auth.isAdmin, isFalse);
      expect(auth.currentUser?.name, 'Rina');
    });

    test('login admin memiliki akses admin', () async {
      final auth = AuthRepository(const ParkFlowService());
      await auth.login('admin', 'admin123');

      expect(auth.isAdmin, isTrue);
    });

    test('kredensial salah gagal; logout mengosongkan sesi', () async {
      final auth = AuthRepository(const ParkFlowService());

      expect(await auth.login('rina', 'salah'), isFalse);
      expect(auth.isLoggedIn, isFalse);

      await auth.login('rina', 'user123');
      auth.logout();
      expect(auth.isLoggedIn, isFalse);
    });
  });
}
