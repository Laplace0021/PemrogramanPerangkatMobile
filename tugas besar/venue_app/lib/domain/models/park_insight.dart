class ParkInsight {
  final String id;
  final String title;
  final String summary;
  final String type; // 'Analitik' atau 'Merch'
  final String metricLabel;
  final int requiredPoints; // 0 untuk welcome merch & analitik, >0 untuk tier merch
  final String emoji; // visual merch pada galeri

  const ParkInsight({
    required this.id,
    required this.title,
    required this.summary,
    required this.type,
    required this.metricLabel,
    required this.requiredPoints,
    this.emoji = '🎁',
  });

  factory ParkInsight.fromJson(Map<String, dynamic> json) {
    return ParkInsight(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      type: json['type'] as String,
      metricLabel: json['metricLabel'] as String,
      requiredPoints: json['requiredPoints'] as int,
      emoji: json['emoji'] as String? ?? '🎁',
    );
  }

  bool get isAnalytic => type == 'Analitik';
  bool get isMerch => type == 'Merch';

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'summary': summary,
        'type': type,
        'metricLabel': metricLabel,
        'requiredPoints': requiredPoints,
        'emoji': emoji,
      };
}
