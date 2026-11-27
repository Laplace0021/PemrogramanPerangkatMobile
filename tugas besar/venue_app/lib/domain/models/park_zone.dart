/// Zona/booth pada venue AFA Singapore 2026.
class ParkZone {
  final String id;
  final String name;
  final String category; // 'Panggung', 'Booth', atau 'Kuliner'
  final String crowdLevel; // 'Rendah', 'Sedang', atau 'Padat'
  final int visitPoints;
  final String scheduleLabel;
  final bool isTodayHighlight;

  /// Posisi pada denah sebagai fraksi 0..1 dari lebar/tinggi denah.
  final double mapLeft;
  final double mapTop;
  final double mapWidth;
  final double mapHeight;

  const ParkZone({
    required this.id,
    required this.name,
    required this.category,
    required this.crowdLevel,
    required this.visitPoints,
    required this.scheduleLabel,
    required this.isTodayHighlight,
    this.mapLeft = 0,
    this.mapTop = 0,
    this.mapWidth = 0.2,
    this.mapHeight = 0.2,
  });

  factory ParkZone.fromJson(Map<String, dynamic> json) {
    return ParkZone(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      crowdLevel: json['crowdLevel'] as String,
      visitPoints: json['visitPoints'] as int,
      scheduleLabel: json['scheduleLabel'] as String,
      isTodayHighlight: json['isTodayHighlight'] as bool? ?? false,
      mapLeft: (json['mapLeft'] as num?)?.toDouble() ?? 0,
      mapTop: (json['mapTop'] as num?)?.toDouble() ?? 0,
      mapWidth: (json['mapWidth'] as num?)?.toDouble() ?? 0.2,
      mapHeight: (json['mapHeight'] as num?)?.toDouble() ?? 0.2,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'crowdLevel': crowdLevel,
        'visitPoints': visitPoints,
        'scheduleLabel': scheduleLabel,
        'isTodayHighlight': isTodayHighlight,
        'mapLeft': mapLeft,
        'mapTop': mapTop,
        'mapWidth': mapWidth,
        'mapHeight': mapHeight,
      };
}
