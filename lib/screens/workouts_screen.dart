import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_constants.dart';
import '../providers/workout_provider.dart';
import '../models/remote_exercise_model.dart';
import '../services/api_service.dart';
import '../widgets/workout_card.dart';

class WorkoutsScreen extends ConsumerWidget {
  final ValueChanged<int> onWorkoutCompleted;

  const WorkoutsScreen({super.key, required this.onWorkoutCompleted});

  String _getErrorMessage(Object error) {
    if (error is ApiException) {
      return error.message;
    }

    if (error is FormatException) {
      return error.message;
    }

    return 'حدث خطأ أثناء تحميل التمارين الإضافية. حاول مرة أخرى.';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workouts = ref.watch(workoutProvider);
    final remoteExercises = ref.watch(remoteExercisesProvider);

    return workouts.when(
      loading: () =>
          const Center(child: CircularProgressIndicator(color: orange)),

      error: (error, stackTrace) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: orange, size: 45),
            const SizedBox(height: 12),
            const Text('حدث خطأ أثناء تحميل التمارين الأساسية'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(workoutProvider);
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),

      data: (exercises) {
        return SafeArea(
          child: RefreshIndicator(
            color: orange,
            onRefresh: () async {
              try {
                await Future.wait([
                  ref.refresh(workoutProvider.future),
                  ref.refresh(remoteExercisesProvider.future),
                ]);
              } catch (_) {
                // Errors are displayed by the corresponding AsyncValue.
              }
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'التمارين 🏋️',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'اختار التمرين المناسب ليك وابدأ رحلتك',
                  style: TextStyle(color: Colors.white60, fontSize: 13),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    const Icon(
                      Icons.grid_view_rounded,
                      color: orange,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${exercises.length} تمرين أساسي',
                      style: const TextStyle(
                        color: orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                if (exercises.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('لا توجد تمارين أساسية حاليًا'),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final screenWidth = constraints.maxWidth;

                      final crossAxisCount = screenWidth >= 1000
                          ? 4
                          : screenWidth >= 650
                          ? 3
                          : 2;

                      final aspectRatio = crossAxisCount == 2
                          ? 0.68
                          : crossAxisCount == 3
                          ? 0.82
                          : 0.72;

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: exercises.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: aspectRatio,
                        ),
                        itemBuilder: (context, index) {
                          final exercise = exercises[index];

                          return WorkoutCard(
                            workout: exercise,
                            icon: Icons.fitness_center,
                            onWorkoutCompleted: onWorkoutCompleted,
                          );
                        },
                      );
                    },
                  ),

                const SizedBox(height: 24),

                const Divider(color: Colors.white24),

                const SizedBox(height: 16),

                const Text(
                  'تمارين إضافية من الإنترنت 🌐',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 6),

                const Text(
                  'تمارين يتم تحميلها من مصدر خارجي',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),

                const SizedBox(height: 16),

                remoteExercises.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(25),
                    child: Center(
                      child: CircularProgressIndicator(color: orange),
                    ),
                  ),

                  error: (error, stackTrace) => _RemoteError(
                    message: _getErrorMessage(error),
                    onRetry: () {
                      ref.invalidate(remoteExercisesProvider);
                    },
                  ),

                  data: (remoteList) {
                    if (remoteList.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: Text('لا توجد تمارين إضافية حاليًا'),
                        ),
                      );
                    }

                    return Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              '${remoteList.length} تمرين إضافي',
                              style: const TextStyle(
                                color: orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        for (final exercise in remoteList)
                          _RemoteExerciseCard(exercise: exercise),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RemoteError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _RemoteError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Icon(Icons.wifi_off_rounded, color: orange, size: 35),
          const SizedBox(height: 10),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}

class _RemoteExerciseCard extends StatelessWidget {
  final RemoteExerciseModel exercise;

  const _RemoteExerciseCard({required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: exercise.imageUrl != null
                ? Image.network(
                    exercise.imageUrl!,
                    width: 75,
                    height: 75,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _imagePlaceholder();
                    },
                  )
                : _imagePlaceholder(),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  exercise.category,
                  style: const TextStyle(color: orange, fontSize: 12),
                ),

                if (exercise.description.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    exercise.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],

                if (exercise.muscles.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    'العضلات: ${exercise.muscles.join('، ')}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: 75,
      height: 75,
      color: background,
      child: const Icon(Icons.fitness_center, color: orange, size: 30),
    );
  }
}
