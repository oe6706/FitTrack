import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../models/workout_model.dart';
import '../app_constants.dart';

class WorkoutDetailsScreen extends StatelessWidget {
  final WorkoutModel workout;
  final IconData icon;
  final ValueChanged<int> onWorkoutCompleted;

  const WorkoutDetailsScreen({
    super.key,
    required this.workout,
    required this.icon,
    required this.onWorkoutCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final imagePath = 'assets/images/exercises/${workout.id}.png';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل التمرين'), centerTitle: true),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 5),

              _WorkoutImage(imagePath: imagePath, icon: icon, height: 230),

              const SizedBox(height: 22),

              Center(
                child: Text(
                  workout.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.access_time, color: orange, size: 19),
                  const SizedBox(width: 7),
                  Text(
                    '${workout.durationMinutes} دقائق',
                    style: const TextStyle(color: orange, fontSize: 15),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _SectionTitle(
                title: 'العضلات المستهدفة',
                icon: Icons.fitness_center,
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: workout.targetMuscles.map((muscle) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: orange.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: orange.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      muscle,
                      style: const TextStyle(
                        color: orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              _SectionTitle(title: 'تفاصيل التدريب', icon: Icons.assignment),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _InfoCard(
                      icon: Icons.repeat,
                      title: 'المجموعات',
                      value: '${workout.sets}',
                      subtitle: 'مجموعات',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _InfoCard(
                      icon: Icons.fitness_center,
                      title: 'التكرارات',
                      value: workout.reps,
                      subtitle: 'لكل مجموعة',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _SectionTitle(title: 'طريقة أداء التمرين', icon: Icons.menu_book),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  workout.details,
                  style: const TextStyle(fontSize: 16, height: 1.9),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(17),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    context.push(
                      '/workout-session',
                      extra: {
                        'workout': workout,
                        'icon': icon,
                        'onWorkoutCompleted': onWorkoutCompleted,
                      },
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text(
                    'ابدأ التمرين',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: orange, size: 22),
        const SizedBox(width: 9),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: orange, size: 25),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: orange,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _WorkoutImage extends StatelessWidget {
  final String imagePath;
  final IconData icon;
  final double height;

  const _WorkoutImage({
    required this.imagePath,
    required this.icon,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(icon, color: orange, size: 85);
        },
      ),
    );
  }
}

class WorkoutSessionScreen extends StatefulWidget {
  final WorkoutModel workout;
  final IconData icon;
  final ValueChanged<int> onWorkoutCompleted;

  const WorkoutSessionScreen({
    super.key,
    required this.workout,
    required this.icon,
    required this.onWorkoutCompleted,
  });

  @override
  State<WorkoutSessionScreen> createState() => _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState extends State<WorkoutSessionScreen> {
  int seconds = 0;
  int currentSet = 1;

  int get totalSets => widget.workout.sets;

  int restSeconds = 30;

  bool completed = false;
  bool isResting = false;

  Timer? workoutTimer;
  Timer? restTimer;

  @override
  void initState() {
    super.initState();

    workoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && !completed) {
        setState(() {
          seconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    workoutTimer?.cancel();
    restTimer?.cancel();
    super.dispose();
  }

  void startRestTimer() {
    restTimer?.cancel();

    restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      if (restSeconds <= 1) {
        timer.cancel();
        moveToNextSet();
      } else {
        setState(() {
          restSeconds--;
        });
      }
    });
  }

  void moveToNextSet() {
    restTimer?.cancel();

    if (!mounted) return;

    setState(() {
      isResting = false;
      restSeconds = 30;
      currentSet++;
    });
  }

  void skipRest() {
    moveToNextSet();
  }

  void completeSet() {
    if (currentSet < totalSets) {
      setState(() {
        isResting = true;
        restSeconds = 30;
      });

      startRestTimer();
    } else {
      setState(() {
        completed = true;
      });

      workoutTimer?.cancel();
      restTimer?.cancel();

      widget.onWorkoutCompleted(seconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    final imagePath = 'assets/images/exercises/${widget.workout.id}.png';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('جلسة التمرين'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(22),
          child: completed
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.emoji_events, color: orange, size: 90),
                    const Text(
                      'أحسنت! 💪',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'الوقت المستغرق: '
                      '${minutes.toString().padLeft(2, '0')}:'
                      '${remainingSeconds.toString().padLeft(2, '0')}',
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: () => context.pop(),
                      child: const Text('العودة للتمارين'),
                    ),
                  ],
                )
              : isResting
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.self_improvement, color: orange, size: 90),
                    const SizedBox(height: 25),
                    const Center(
                      child: Text(
                        'وقت الراحة 😌',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Center(
                      child: Text(
                        'استعد للمجموعة التالية',
                        style: TextStyle(color: Colors.white60, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 35),
                    Center(
                      child: Text(
                        '00:${restSeconds.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: orange,
                          fontSize: 55,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LinearProgressIndicator(
                      value: restSeconds / 30,
                      color: orange,
                      backgroundColor: Colors.white12,
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(17),
                      ),
                      onPressed: skipRest,
                      child: const Text(
                        'تخطي الراحة',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    Expanded(
                      flex: 3,
                      child: _WorkoutImage(
                        imagePath: imagePath,
                        icon: widget.icon,
                        height: double.infinity,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Center(
                      child: Text(
                        widget.workout.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${widget.workout.sets} مجموعات × '
                      '${widget.workout.reps}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white60),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const Text('وقت التمرين'),
                          const SizedBox(height: 8),
                          Text(
                            '${minutes.toString().padLeft(2, '0')}:'
                            '${remainingSeconds.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                              color: orange,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const Text('المجموعة الحالية'),
                          const SizedBox(height: 10),
                          Text(
                            '$currentSet / $totalSets',
                            style: const TextStyle(
                              color: orange,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(widget.workout.reps),
                          const SizedBox(height: 15),
                          LinearProgressIndicator(
                            value: currentSet / totalSets,
                            color: orange,
                            backgroundColor: Colors.white12,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(17),
                      ),
                      onPressed: completeSet,
                      child: Text(
                        currentSet == totalSets
                            ? 'إنهاء التمرين'
                            : 'إكمال المجموعة',
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
        ),
      ),
    );
  }
}
