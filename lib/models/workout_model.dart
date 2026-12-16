class WorkoutModel {
  final String id;
  final String name;
  final String details;
  final int durationMinutes;
  final List<String> targetMuscles;
  final int sets;
  final String reps;

  const WorkoutModel({
    required this.id,
    required this.name,
    required this.details,
    required this.durationMinutes,
    this.targetMuscles = const [],
    this.sets = 3,
    this.reps = '12 تكرار',
  });

  factory WorkoutModel.fromJson(Map<String, dynamic> json) {
    return WorkoutModel(
      id: json['id'].toString(),
      name: json['name'] as String,
      details: json['details'] as String,
      durationMinutes: json['durationMinutes'] as int,
      targetMuscles: List<String>.from(json['targetMuscles'] ?? []),
      sets: json['sets'] as int? ?? 3,
      reps: json['reps']?.toString() ?? '12 تكرار',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'details': details,
      'durationMinutes': durationMinutes,
      'targetMuscles': targetMuscles,
      'sets': sets,
      'reps': reps,
    };
  }
}
