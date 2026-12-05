import 'package:wonderpass/domain/models/app_user.dart';
import 'package:wonderpass/domain/models/park_insight.dart';
import 'package:wonderpass/domain/models/park_mission.dart';
import 'package:wonderpass/domain/models/park_zone.dart';

class _Account {
  final String password;
  final AppUser user;
  const _Account(this.password, this.user);
}

/// Sumber data simulasi untuk Disneyland Park. Tidak menyimpan state UI.
class ParkFlowService {
  const ParkFlowService();

  static const _delay = Duration(milliseconds: 300);

  // ── Autentikasi (demo) ────────────────────────────────────────────────
  static const _accounts = <String, _Account>{
    'rina': _Account(
      'user123',
      AppUser(id: 'u-1', name: 'Rina', username: 'rina', role: 'user'),
    ),
    'admin': _Account(
      'admin123',
      AppUser(id: 'u-0', name: 'Cast Admin', username: 'admin', role: 'admin'),
    ),
  };

  /// Mengembalikan [AppUser] bila kredensial valid, selain itu null.
  Future<AppUser?> authenticate(String username, String password) async {
    await Future<void>.delayed(_delay);
    final account = _accounts[username.trim().toLowerCase()];
    if (account == null || account.password != password) return null;
    return account.user;
  }

  // ── Data ──────────────────────────────────────────────────────────────
  Future<List<ParkZone>> fetchZones() async {
    await Future<void>.delayed(_delay);
    return _zones;
  }

  Future<List<ParkMission>> fetchMissions() async {
    await Future<void>.delayed(_delay);
    return _missions;
  }

  Future<List<ParkInsight>> fetchInsights() async {
    await Future<void>.delayed(_delay);
    return _insights;
  }

  // Denah ilustrasi Disneyland Lands (Main Street U.S.A. hingga Galaxy's Edge).
  static const List<ParkZone> _zones = [
    // Baris 1 — Wahana Ikonik
    ParkZone(
      id: 'zone-1', name: 'Fantasyland Castle', category: 'Wahana',
      crowdLevel: 'Padat', visitPoints: 30, scheduleLabel: '09:00 - 22:00',
      isTodayHighlight: true,
      mapLeft: 0.02, mapTop: 0.03, mapWidth: 0.30, mapHeight: 0.25,
    ),
    ParkZone(
      id: 'zone-2', name: 'Tomorrowland Space', category: 'Wahana',
      crowdLevel: 'Sedang', visitPoints: 40, scheduleLabel: '09:00 - 22:00',
      isTodayHighlight: true,
      mapLeft: 0.34, mapTop: 0.03, mapWidth: 0.28, mapHeight: 0.25,
    ),
    ParkZone(
      id: 'zone-3', name: 'Star Wars: Galaxy Edge', category: 'Wahana',
      crowdLevel: 'Padat', visitPoints: 35, scheduleLabel: '09:00 - 22:00',
      isTodayHighlight: false,
      mapLeft: 0.64, mapTop: 0.03, mapWidth: 0.34, mapHeight: 0.25,
    ),
    // Baris 2 — Parade & Atraksi
    ParkZone(
      id: 'zone-4', name: 'Main Street Parade', category: 'Parade',
      crowdLevel: 'Padat', visitPoints: 25, scheduleLabel: '15:00 & 20:30',
      isTodayHighlight: true,
      mapLeft: 0.02, mapTop: 0.31, mapWidth: 0.40, mapHeight: 0.29,
    ),
    ParkZone(
      id: 'zone-5', name: 'Adventureland Jungle', category: 'Parade',
      crowdLevel: 'Rendah', visitPoints: 35, scheduleLabel: '09:00 - 21:00',
      isTodayHighlight: false,
      mapLeft: 0.44, mapTop: 0.31, mapWidth: 0.26, mapHeight: 0.29,
    ),
    ParkZone(
      id: 'zone-6', name: 'Mickey Toontown', category: 'Parade',
      crowdLevel: 'Sedang', visitPoints: 30, scheduleLabel: '09:00 - 20:00',
      isTodayHighlight: false,
      mapLeft: 0.72, mapTop: 0.31, mapWidth: 0.26, mapHeight: 0.29,
    ),
    // Baris 3 — Kuliner
    ParkZone(
      id: 'zone-7', name: 'Plaza Inn Dining', category: 'Kuliner',
      crowdLevel: 'Sedang', visitPoints: 20, scheduleLabel: '10:00 - 21:30',
      isTodayHighlight: false,
      mapLeft: 0.02, mapTop: 0.63, mapWidth: 0.32, mapHeight: 0.26,
    ),
    ParkZone(
      id: 'zone-8', name: 'Royal Banquet Hall', category: 'Kuliner',
      crowdLevel: 'Rendah', visitPoints: 25, scheduleLabel: '11:00 - 21:00',
      isTodayHighlight: false,
      mapLeft: 0.36, mapTop: 0.63, mapWidth: 0.28, mapHeight: 0.26,
    ),
    ParkZone(
      id: 'zone-9', name: 'Churro & Dole Whip', category: 'Kuliner',
      crowdLevel: 'Rendah', visitPoints: 15, scheduleLabel: '09:30 - 22:00',
      isTodayHighlight: false,
      mapLeft: 0.66, mapTop: 0.63, mapWidth: 0.32, mapHeight: 0.26,
    ),
  ];

  static const List<ParkMission> _missions = [
    ParkMission(
      id: 'mission-1', zoneId: 'zone-1',
      title: 'Selfie di depan Sleeping Beauty Castle',
      description: 'Ambil foto dirimu dengan latar menara kastil Fantasyland.',
      pointsReward: 30, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-2', zoneId: 'zone-2',
      title: 'Foto di gerbang Space Mountain',
      description: 'Abadikan momen sebelum menaiki wahana luar angkasa Tomorrowland.',
      pointsReward: 40, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-3', zoneId: 'zone-3',
      title: 'Temukan Millennium Falcon',
      description: 'Foto pesawat ikonik di area Star Wars: Galaxy Edge.',
      pointsReward: 35, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-4', zoneId: 'zone-5',
      title: 'Jelajah Adventureland Jungle',
      description: 'Kunjungi zona yang lebih sepi dan foto jembatan ekspedisi.',
      pointsReward: 35, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-5', zoneId: 'zone-6',
      title: 'Pose di rumah Mickey Toontown',
      description: 'Ambil foto ceria di depan pintu ikonik Mickey Mouse.',
      pointsReward: 30, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-6', zoneId: 'zone-9',
      title: 'Cicipi Mickey Churro & Dole Whip',
      description: 'Foto camilan khas Disneyland di stan Churro & Dole Whip.',
      pointsReward: 20, isCompleted: false,
    ),
    ParkMission(
      id: 'mission-7', zoneId: 'zone-8',
      title: 'Istirahat di Royal Banquet Hall',
      description: 'Foto dekorasi kerajaan saat beristirahat di area kuliner sepi.',
      pointsReward: 25, isCompleted: false,
    ),
  ];

  static const List<ParkInsight> _insights = [
    ParkInsight(
      id: 'insight-1',
      title: 'Fantasyland Castle: Puncak Keramaian',
      summary: 'Kepadatan memuncak pukul 14:30–16:00 menjelang parade sore.',
      type: 'Analitik',
      metricLabel: 'Padat 15:00',
      requiredPoints: 0,
    ),
    ParkInsight(
      id: 'insight-2',
      title: 'Adventureland: Pemerataan Pengunjung',
      summary: 'Misi foto mengalihkan 31% antrean dari Fantasyland ke Adventureland.',
      type: 'Analitik',
      metricLabel: 'Kepadatan -31%',
      requiredPoints: 0,
    ),
    ParkInsight(
      id: 'insight-3',
      title: 'Penyelesaian Misi Kuliner Zona Sepi',
      summary: 'Misi di Royal Banquet Hall dan Churro Stand paling sering diselesaikan.',
      type: 'Analitik',
      metricLabel: 'Selesai 68%',
      requiredPoints: 0,
    ),
    ParkInsight(
      id: 'insight-4',
      title: 'First Visit Castle Pin',
      summary: 'Pin perayaan kunjungan perdana ke Disneyland. Gratis untuk semua tamu!',
      type: 'Merch',
      metricLabel: '0 Poin (Welcome Merch)',
      requiredPoints: 0,
      emoji: '🏰',
    ),
    ParkInsight(
      id: 'insight-5',
      title: 'Mickey Ears Headband',
      summary: 'Bando telinga Mickey klasik edisi Disneyland Park.',
      type: 'Merch',
      metricLabel: '50 Poin',
      requiredPoints: 50,
      emoji: '🐭',
    ),
    ParkInsight(
      id: 'insight-6',
      title: 'Magic Kingdom Lanyard & Badge',
      summary: 'Lanyard kolektor pin dengan gantungan kastil berkilau.',
      type: 'Merch',
      metricLabel: '100 Poin',
      requiredPoints: 100,
      emoji: '✨',
    ),
    ParkInsight(
      id: 'insight-7',
      title: 'Disneyland Spirit Jersey Tote',
      summary: 'Tote bag edisi terbatas eksklusif penjelajah seluruh land.',
      type: 'Merch',
      metricLabel: '180 Poin',
      requiredPoints: 180,
      emoji: '🎒',
    ),
  ];
}
