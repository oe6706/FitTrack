import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/workout_card.dart';
import '../models/workout_model.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onWorkoutCompleted;
  final int completedWorkouts;
  final int totalWorkoutSeconds;
  final double currentWeight;

  const HomeScreen({
    super.key,
    required this.onWorkoutCompleted,
    required this.completedWorkouts,
    required this.totalWorkoutSeconds,
    required this.currentWeight,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Welcome header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'أهلاً بيك 👋',
                    style: TextStyle(color: Colors.white60, fontSize: 15),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'جاهز تتمرن النهارده؟',
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: orange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.fitness_center,
                  color: orange,
                  size: 27,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Daily activity
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Color(0xFFFF7A1A), Color(0xFFB84908)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: orange.withValues(alpha: 0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'نشاطك اليومي',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'حافظ على استمراريتك وحقق أهدافك!',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 23),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ActivityItem(
                      icon: Icons.local_fire_department,
                      value: '350',
                      label: 'سعر حراري',
                    ),
                    ActivityItem(
                      icon: Icons.timer_outlined,
                      value: (totalWorkoutSeconds ~/ 60).toString(),
                      label: 'دقيقة',
                    ),
                    ActivityItem(
                      icon: Icons.fitness_center,
                      value: completedWorkouts.toString(),
                      label: 'تمارين',
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'إحصائياتك'),
          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'الوزن الحالي',
                  value: '${currentWeight.toStringAsFixed(1)} KG',
                  icon: Icons.monitor_weight_outlined,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: StatCard(
                  title: 'أيام التدريب',
                  value: '12',
                  icon: Icons.calendar_month,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'استهدف عضلاتك'),
          const SizedBox(height: 15),

          SizedBox(
            height: 105,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                MuscleItem(name: 'الصدر', icon: Icons.fitness_center),
                MuscleItem(name: 'الظهر', icon: Icons.accessibility_new),
                MuscleItem(name: 'الأرجل', icon: Icons.directions_walk),
                MuscleItem(name: 'الأكتاف', icon: Icons.sports_gymnastics),
                MuscleItem(name: 'الذراع', icon: Icons.sports_handball),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'تمارين مقترحة'),
          const SizedBox(height: 15),

          WorkoutCard(
            workout: const WorkoutModel(
              id: 'home_1',
              name: 'تمرين ضغط الصدر',
              details: 'تمرين لتقوية عضلات الصدر',
              durationMinutes: 30,
              targetMuscles: ['الصدر', 'الترايسبس'],
              sets: 3,
              reps: '12 تكرار',
            ),
            icon: Icons.fitness_center,
            onWorkoutCompleted: onWorkoutCompleted,
          ),

          WorkoutCard(
            workout: const WorkoutModel(
              id: 'home_2',
              name: 'تمرين السكوات',
              details: 'تمرين لتقوية عضلات الأرجل',
              durationMinutes: 25,
              targetMuscles: ['الفخذ الأمامي', 'الأرداف'],
              sets: 3,
              reps: '15 تكرار',
            ),
            icon: Icons.accessibility_new,
            onWorkoutCompleted: onWorkoutCompleted,
          ),

          WorkoutCard(
            workout: const WorkoutModel(
              id: 'home_3',
              name: 'تمرين البايسبس',
              details: 'تمرين لتقوية عضلات الذراع',
              durationMinutes: 20,
              targetMuscles: ['البايسبس', 'الساعد'],
              sets: 3,
              reps: '12 تكرار',
            ),
            icon: Icons.sports_gymnastics,
            onWorkoutCompleted: onWorkoutCompleted,
          ),
        ],
      ),
    );
  }
}
