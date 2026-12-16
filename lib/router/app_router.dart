import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';
import '../models/workout_model.dart';
import '../providers/user_provider.dart';
import '../screens/main_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/workout_details_screen.dart';

const String _splashPath = '/splash';
const String _onboardingPath = '/onboarding';

bool isValidWorkoutData(Object? extra) {
  if (extra is! Map<String, dynamic>) return false;

  return extra['workout'] is WorkoutModel &&
      extra['icon'] is IconData &&
      extra['onWorkoutCompleted'] is ValueChanged<int>;
}

String? _guard(Ref ref, String location) {
  final user = ref.read(userProvider);

  if (user.isLoading) {
    return location == _splashPath ? null : _splashPath;
  }

  final isLoggedIn = user.value != null;

  if (!isLoggedIn) {
    return location == _onboardingPath ? null : _onboardingPath;
  }

  if (location == _onboardingPath || location == _splashPath) return '/';

  return null;
}

String? _validateWorkoutExtra(GoRouterState state) {
  return isValidWorkoutData(state.extra) ? null : '/';
}

Widget _buildNotFound(BuildContext context, GoRouterState state) {
  return Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('صفحة غير موجودة'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: orange, size: 80),
            const SizedBox(height: 20),
            const Text(
              'عذرًا، الصفحة المطلوبة غير موجودة',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('العودة للرئيسية'),
            ),
          ],
        ),
      ),
    ),
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);

  ref.listen(userProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) => _guard(ref, state.matchedLocation),
    errorBuilder: _buildNotFound,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const MainScreen()),
      GoRoute(
        path: _splashPath,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: _onboardingPath,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/workout-details',
        redirect: (context, state) => _validateWorkoutExtra(state),
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;

          return WorkoutDetailsScreen(
            workout: data['workout'] as WorkoutModel,
            icon: data['icon'] as IconData,
            onWorkoutCompleted: data['onWorkoutCompleted'] as ValueChanged<int>,
          );
        },
      ),
      GoRoute(
        path: '/workout-session',
        redirect: (context, state) => _validateWorkoutExtra(state),
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;

          return WorkoutSessionScreen(
            workout: data['workout'] as WorkoutModel,
            icon: data['icon'] as IconData,
            onWorkoutCompleted: data['onWorkoutCompleted'] as ValueChanged<int>,
          );
        },
      ),
    ],
  );
});
