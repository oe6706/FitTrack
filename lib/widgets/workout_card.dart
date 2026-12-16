import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../app_constants.dart';
import '../models/workout_model.dart';

void _emptyCallback(int seconds) {}

class WorkoutCard extends StatelessWidget {
  final WorkoutModel workout;
  final IconData icon;
  final ValueChanged<int> onWorkoutCompleted;

  const WorkoutCard({
    super.key,
    required this.workout,
    required this.icon,
    this.onWorkoutCompleted = _emptyCallback,
  });

  @override
  Widget build(BuildContext context) {
    final imagePath = 'assets/images/exercises/${workout.id}.png';

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          context.push(
            '/workout-details',
            extra: {
              'workout': workout,
              'icon': icon,
              'onWorkoutCompleted': onWorkoutCompleted,
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      imagePath,
                      width: double.infinity,
                      height: 135,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 135,
                          color: orange.withValues(alpha: 0.15),
                          child: Icon(icon, color: orange, size: 42),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.timer_outlined,
                            color: orange,
                            size: 13,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${workout.durationMinutes} دقائق',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                workout.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              if (workout.targetMuscles.isNotEmpty)
                Row(
                  children: [
                    const Icon(Icons.fitness_center, color: orange, size: 14),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        workout.targetMuscles.take(2).join(' • '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 8),

              Row(
                children: [
                  const Icon(Icons.repeat, color: orange, size: 14),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${workout.sets} مجموعات × ${workout.reps}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: Colors.white54,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
