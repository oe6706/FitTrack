class Validators {
  const Validators._();

  static double? parseNumber(String? value) {
    return double.tryParse((value ?? '').trim().replaceAll(',', '.'));
  }

  static String? name(String? value) {
    final text = (value ?? '').trim();

    if (text.isEmpty) return 'من فضلك أدخل اسمك';
    if (text.length < 2) return 'الاسم قصير جدًا';

    return null;
  }

  static String? height(String? value) {
    return _range(value, label: 'الطول', unit: 'سم', min: 100, max: 250);
  }

  static String? weight(String? value) {
    return _range(value, label: 'الوزن', unit: 'كجم', min: 30, max: 300);
  }

  static String? _range(
    String? value, {
    required String label,
    required String unit,
    required double min,
    required double max,
  }) {
    if ((value ?? '').trim().isEmpty) return 'من فضلك أدخل $label';

    final number = parseNumber(value);

    if (number == null) return 'أدخل رقمًا صحيحًا';
    if (number < min || number > max) {
      return '$label لازم يكون بين ${min.toInt()} و${max.toInt()} $unit';
    }

    return null;
  }
}
