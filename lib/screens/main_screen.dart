import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app_constants.dart';
import '../providers/fittrack_provider.dart';
import '../providers/user_provider.dart';

import 'home_screen.dart';
import 'workouts_screen.dart';
import 'progress_screen.dart';
import 'profile_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final userState = ref.read(userProvider);
      final user = userState.value;

      if (user != null) {
        ref.read(fitTrackProvider.notifier).loadUserData(user.id, user.weight);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final fitness = ref.watch(fitTrackProvider);
    final controller = ref.read(fitTrackProvider.notifier);

    if (!fitness.isLoaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: orange)),
      );
    }

    final pages = [
      HomeScreen(
        onWorkoutCompleted: controller.addCompletedWorkout,
        completedWorkouts: fitness.completedWorkouts,
        totalWorkoutSeconds: fitness.totalWorkoutSeconds,
        currentWeight: fitness.currentWeight,
      ),
      WorkoutsScreen(onWorkoutCompleted: controller.addCompletedWorkout),
      ProgressScreen(
        completedWorkouts: fitness.completedWorkouts,
        totalWorkoutSeconds: fitness.totalWorkoutSeconds,
        weightHistory: fitness.weightHistory,
        weightDates: fitness.weightDates,
      ),
      ProfileScreen(
        currentWeight: fitness.currentWeight,
        onWeightChanged: controller.updateWeight,
      ),
    ];

    final selectedIndex =
        int.tryParse(
          GoRouterState.of(context).uri.queryParameters['tab'] ?? '0',
        ) ??
        0;

    final safeIndex = selectedIndex.clamp(0, 3);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(index: safeIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: safeIndex,
          onDestinationSelected: (index) {
            context.go('/?tab=$index');
          },
          backgroundColor: cardColor,
          indicatorColor: orange.withValues(alpha: 0.2),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: orange),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.fitness_center),
              selectedIcon: Icon(Icons.fitness_center, color: orange),
              label: 'التمارين',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart),
              selectedIcon: Icon(Icons.bar_chart, color: orange),
              label: 'تقدمي',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: orange),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}
