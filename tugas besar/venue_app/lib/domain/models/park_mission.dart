class ParkMission {
  final String id;
  final String zoneId;
  final String title;
  final String description;
  final int pointsReward;
  final bool isCompleted;

  /// Bukti foto misi. Null jika belum diunggah.
  final String? photoPath;

  const ParkMission({
    required this.id,
    required this.zoneId,
    required this.title,
    required this.description,
    required this.pointsReward,
    required this.isCompleted,
    this.photoPath,
  });

  factory ParkMission.fromJson(Map<String, dynamic> json) {
    return ParkMission(
      id: json['id'] as String,
      zoneId: json['zoneId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      pointsReward: json['pointsReward'] as int,
      isCompleted: json['isCompleted'] as bool,
      photoPath: json['photoPath'] as String?,
    );
  }

  ParkMission copyWith({
    String? id,
    String? zoneId,
    String? title,
    String? description,
    int? pointsReward,
    bool? isCompleted,
    String? photoPath,
    bool clearPhoto = false,
  }) {
    return ParkMission(
      id: id ?? this.id,
      zoneId: zoneId ?? this.zoneId,
      title: title ?? this.title,
      description: description ?? this.description,
      pointsReward: pointsReward ?? this.pointsReward,
      isCompleted: isCompleted ?? this.isCompleted,
      photoPath: clearPhoto ? null : (photoPath ?? this.photoPath),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'zoneId': zoneId,
        'title': title,
        'description': description,
        'pointsReward': pointsReward,
        'isCompleted': isCompleted,
        'photoPath': photoPath,
      };
}
