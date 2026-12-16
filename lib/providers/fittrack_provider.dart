import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FitTrackState {
  final int completedWorkouts;
  final int totalWorkoutSeconds;
  final double currentWeight;
  final bool isLoaded;
  final List<DateTime> weightDates;
  final List<double> weightHistory;

  FitTrackState({
    this.completedWorkouts = 0,
    this.totalWorkoutSeconds = 0,
    this.currentWeight = 75,
    this.isLoaded = false,
    List<DateTime> weightDates = const [],
    List<double> weightHistory = const [],
  }) : weightDates = List.unmodifiable(weightDates),
       weightHistory = List.unmodifiable(weightHistory);

  FitTrackState copyWith({
    int? completedWorkouts,
    int? totalWorkoutSeconds,
    double? currentWeight,
    bool? isLoaded,
    List<DateTime>? weightDates,
    List<double>? weightHistory,
  }) {
    return FitTrackState(
      completedWorkouts: completedWorkouts ?? this.completedWorkouts,
      totalWorkoutSeconds: totalWorkoutSeconds ?? this.totalWorkoutSeconds,
      currentWeight: currentWeight ?? this.currentWeight,
      isLoaded: isLoaded ?? this.isLoaded,
      weightDates: weightDates ?? this.weightDates,
      weightHistory: weightHistory ?? this.weightHistory,
    );
  }
}

final fitTrackProvider = NotifierProvider<FitTrackNotifier, FitTrackState>(
  FitTrackNotifier.new,
);

class FitTrackNotifier extends Notifier<FitTrackState> {
  String? _activeUserId;
  int _loadRequest = 0;

  String get _weightKey => 'currentWeight_$_activeUserId';
  String get _historyKey => 'weightHistory_$_activeUserId';
  String get _datesKey => 'weightDates_$_activeUserId';

  @override
  FitTrackState build() {
    return FitTrackState();
  }

  Future<void> loadUserData(String userId, double initialWeight) async {
    if (state.isLoaded && _activeUserId == userId) return;

    final request = ++_loadRequest;
    _activeUserId = userId;

    state = FitTrackState();

    try {
      final prefs = await SharedPreferences.getInstance();

      if (request != _loadRequest) return;

      var savedWeight = prefs.getDouble(_weightKey);
      var savedWeights = prefs.getStringList(_historyKey);
      var savedDates = prefs.getStringList(_datesKey);

      // Migrate old data for the legacy account.
      if (savedWeight == null &&
          savedWeights == null &&
          userId == 'legacy_user') {
        savedWeight = prefs.getDouble('currentWeight');
        savedWeights = prefs.getStringList('weightHistory');
        savedDates = prefs.getStringList('weightDates');

        if (savedWeight != null || savedWeights != null) {
          if (savedWeight != null) {
            await prefs.setDouble(_weightKey, savedWeight);
          }
          if (savedWeights != null) {
            await prefs.setStringList(_historyKey, savedWeights);
          }
          if (savedDates != null) {
            await prefs.setStringList(_datesKey, savedDates);
          }

          await prefs.remove('currentWeight');
          await prefs.remove('weightHistory');
          await prefs.remove('weightDates');
        }
      }

      if (request != _loadRequest) return;

      var currentWeight = savedWeight ?? initialWeight;
      var weights = <double>[];
      var dates = <DateTime>[];

      if (savedWeights != null &&
          savedDates != null &&
          savedWeights.isNotEmpty &&
          savedWeights.length == savedDates.length) {
        final parsedWeights = savedWeights.map(double.tryParse).toList();
        final parsedDates = savedDates.map(DateTime.tryParse).toList();

        if (parsedWeights.every((value) => value != null) &&
            parsedDates.every((value) => value != null)) {
          weights = parsedWeights.cast<double>();
          dates = parsedDates.cast<DateTime>();
          currentWeight = weights.last;
        }
      }

      if (weights.isEmpty) {
        weights.add(currentWeight);
        dates.add(DateTime.now());
      }

      state = FitTrackState(
        currentWeight: currentWeight,
        weightHistory: weights,
        weightDates: dates,
        isLoaded: true,
      );

      await saveData();
    } catch (e) {
      debugPrint('Error loading user fitness data: $e');

      if (request != _loadRequest) return;

      state = FitTrackState(
        currentWeight: initialWeight,
        weightHistory: [initialWeight],
        weightDates: [DateTime.now()],
        isLoaded: true,
      );
    }
  }

  Future<void> saveData() async {
    final userId = _activeUserId;
    if (userId == null || !state.isLoaded) return;

    final currentState = state;

    try {
      final prefs = await SharedPreferences.getInstance();

      if (_activeUserId != userId) return;

      await prefs.setDouble(
        'currentWeight_$userId',
        currentState.currentWeight,
      );

      await prefs.setStringList(
        'weightHistory_$userId',
        currentState.weightHistory.map((weight) => weight.toString()).toList(),
      );

      await prefs.setStringList(
        'weightDates_$userId',
        currentState.weightDates.map((date) => date.toIso8601String()).toList(),
      );
    } catch (e) {
      debugPrint('Error saving user fitness data: $e');
    }
  }

  void addCompletedWorkout(int seconds) {
    state = state.copyWith(
      completedWorkouts: state.completedWorkouts + 1,
      totalWorkoutSeconds: state.totalWorkoutSeconds + seconds,
    );
  }

  Future<void> updateWeight(double newWeight) async {
    if (!state.isLoaded || !newWeight.isFinite || newWeight <= 0) {
      return;
    }

    state = state.copyWith(
      currentWeight: newWeight,
      weightHistory: [...state.weightHistory, newWeight],
      weightDates: [...state.weightDates, DateTime.now()],
    );

    await saveData();
  }

  void resetForLogout() {
    _loadRequest++;
    _activeUserId = null;
    state = FitTrackState();
  }
}
