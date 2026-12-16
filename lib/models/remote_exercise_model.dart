class RemoteExerciseModel {
  final String id;
  final String name;
  final String description;
  final String category;
  final List<String> muscles;
  final String? imageUrl;

  const RemoteExerciseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.muscles,
    this.imageUrl,
  });

  static Map<String, dynamic>? getBestTranslation(Map<String, dynamic> json) {
    final translations = json['translations'];

    if (translations is! List) return null;

    Map<String, dynamic>? fallbackTranslation;

    for (final item in translations) {
      if (item is! Map) continue;

      final translation = Map<String, dynamic>.from(item);
      final name = (translation['name'] ?? '').toString().trim();

      if (name.isEmpty) continue;

      final language = translation['language'];

      // English translation has priority.
      if (language?.toString() == '2') {
        return translation;
      }

      // Keep the first available translation as fallback.
      fallbackTranslation ??= translation;
    }

    return fallbackTranslation;
  }

  factory RemoteExerciseModel.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? '').toString();

    final translation = getBestTranslation(json);

    final translatedName = (translation?['name'] ?? '').toString().trim();

    final name = translatedName.isNotEmpty ? translatedName : 'Exercise $id';

    final rawDescription = (translation?['description'] ?? '').toString();

    final description = rawDescription
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    final rawMuscles = json['muscles'];

    final muscles = rawMuscles is List
        ? rawMuscles
              .whereType<Map>()
              .map((item) {
                return (item['name_en'] ?? item['name'] ?? '')
                    .toString()
                    .trim();
              })
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
        : <String>[];

    String? imageUrl;

    final images = json['images'];

    if (images is List) {
      for (final image in images) {
        if (image is! Map) continue;

        final url = (image['image'] ?? '').toString().trim();

        if (url.isNotEmpty) {
          imageUrl = url;
          break;
        }
      }
    }

    final categoryData = json['category'];

    final category = categoryData is Map
        ? (categoryData['name'] ?? 'General').toString()
        : 'General';

    return RemoteExerciseModel(
      id: id,
      name: name,
      description: description,
      category: category,
      muscles: muscles,
      imageUrl: imageUrl,
    );
  }
}
