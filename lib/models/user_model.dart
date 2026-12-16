class UserModel {
  final String id;
  final String name;
  final double height;
  final double weight;

  const UserModel({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? 'legacy_user',
      name: json['name'] as String,
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'height': height, 'weight': weight};
  }
}
