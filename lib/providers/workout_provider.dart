import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/workout_model.dart';
import '../services/api_service.dart';
import '../services/workout_service.dart';
import '../repositories/workout_repository.dart';
import '../models/remote_exercise_model.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final workoutServiceProvider = Provider<WorkoutService>((ref) {
  return WorkoutService(ref.watch(apiServiceProvider));
});

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepository(ref.watch(workoutServiceProvider));
});

final workoutProvider = FutureProvider<List<WorkoutModel>>((ref) async {
  final repository = ref.watch(workoutRepositoryProvider);

  return repository.getWorkouts();
});

final remoteExercisesProvider = FutureProvider<List<RemoteExerciseModel>>((
  ref,
) async {
  final service = ref.watch(workoutServiceProvider);
  return service.getRemoteExercises();
});
