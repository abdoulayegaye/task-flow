import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/tasks/models/task.dart';
import '../../features/tasks/screens/task_list_screen.dart';
import '../../features/tasks/screens/task_detail_screen.dart';
import '../../features/tasks/screens/task_form_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  redirect: (context, state) async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool('isLoggedIn') ?? false;
    if (loggedIn && state.matchedLocation == '/login') return '/tasks';
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (_, __) => const LoginScreen(),
    ),
    GoRoute(
      path: '/tasks',
      builder: (_, __) => const TaskListScreen(),
      routes: [
        GoRoute(
          path: 'new',
          builder: (_, __) => const TaskFormScreen(),
        ),
        GoRoute(
          path: ':id',
          builder: (_, state) =>
              TaskDetailScreen(task: state.extra as Task),
          routes: [
            GoRoute(
              path: 'edit',
              builder: (_, state) =>
                  TaskFormScreen(task: state.extra as Task),
            ),
          ],
        ),
      ],
    ),
  ],
);
