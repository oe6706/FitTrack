import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weight_chart.dart';

class ProgressScreen extends StatelessWidget {
  final int completedWorkouts;
  final int totalWorkoutSeconds;
  final List<double> weightHistory;
  final List<DateTime> weightDates;

  const ProgressScreen({
    super.key,
    required this.completedWorkouts,
    required this.totalWorkoutSeconds,
    required this.weightHistory,
    required this.weightDates,
  });

  @override
  Widget build(BuildContext context) {
    final double weightChange = weightHistory.length > 1
        ? weightHistory.last - weightHistory[weightHistory.length - 2]
        : 0.0;

    final double progress = (completedWorkouts / 3).clamp(0.0, 1.0).toDouble();

    String message;

    if (completedWorkouts == 0) {
      message = 'لسه مبدأتش! اختار تمرين وابدأ رحلتك 💪';
    } else if (completedWorkouts == 1) {
      message = 'بداية ممتازة! أول تمرين خلصته 👏';
    } else if (completedWorkouts < 5) {
      message = 'أداء رائع! استمر وحقق المزيد 🔥';
    } else {
      message = 'أنت بطل! إنجازاتك بتزيد يوم بعد يوم 🏆';
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'تقدمك 📊',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            'تابع إنجازاتك وشوف تطورك باستمرار',
            style: TextStyle(color: Colors.white60, fontSize: 13),
          ),

          const SizedBox(height: 25),

          // Achievements
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Color(0xFFFF7A1A), Color(0xFFB84908)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: orange.withValues(alpha: 0.16),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(Icons.emoji_events, color: Colors.white, size: 52),
                const SizedBox(height: 14),
                const Text(
                  'إنجازاتك في الجلسة الحالية',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 10),
                Text(
                  '$completedWorkouts',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'تمرين مكتمل',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Daily goal
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.flag_rounded, color: orange, size: 22),
                    SizedBox(width: 9),
                    Text(
                      'هدفك اليومي',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  '$completedWorkouts من 3 تمارين',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 13),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white12,
                    color: orange,
                    minHeight: 11,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  progress >= 1
                      ? 'حققت هدفك اليومي! ممتاز 🎉'
                      : 'متبقي ${(3 - completedWorkouts).clamp(0, 3)} تمارين لتحقيق هدفك',
                  style: const TextStyle(
                    color: orange,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'إحصائياتك'),
          const SizedBox(height: 15),

          StatCard(
            title: 'التمارين المكتملة',
            value: completedWorkouts.toString(),
            icon: Icons.fitness_center,
          ),

          const SizedBox(height: 12),

          StatCard(
            title: 'إجمالي وقت التمرين',
            value: '${totalWorkoutSeconds ~/ 60} دقيقة',
            icon: Icons.timer_outlined,
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'سجل تطور الوزن ⚖️'),
          const SizedBox(height: 15),

          WeightChart(weights: weightHistory, dates: weightDates),

          const SizedBox(height: 18),

          StatCard(
            title: 'التغير عن آخر قياس',
            value: weightChange > 0
                ? '+${weightChange.toStringAsFixed(1)} KG'
                : weightChange < 0
                ? '${weightChange.toStringAsFixed(1)} KG'
                : 'لا يوجد تغيير',
            icon: weightChange > 0
                ? Icons.trending_up
                : weightChange < 0
                ? Icons.trending_down
                : Icons.trending_flat,
          ),

          const SizedBox(height: 18),

          const SectionTitle(title: 'قياساتك السابقة'),
          const SizedBox(height: 12),

          ...weightHistory.reversed.map(
            (weight) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: StatCard(
                title: 'وزنك المسجل',
                value: '${weight.toStringAsFixed(1)} KG',
                icon: Icons.monitor_weight_outlined,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Motivation
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: orange.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_fire_department,
                  color: orange,
                  size: 35,
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
