import '../models/workout_model.dart';
import '../services/workout_service.dart';

class WorkoutRepository {
  final WorkoutService workoutService;

  WorkoutRepository(this.workoutService);

  Future<List<WorkoutModel>> getWorkouts() {
    return workoutService.getWorkouts();
  }
}
