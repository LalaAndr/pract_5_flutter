import 'package:go_router/go_router.dart';

import '../../features/testing/presentation/screens/home_screen.dart';
import '../../features/testing/presentation/screens/column_informatics_screen.dart';
import '../../features/testing/presentation/screens/listview_math_screen.dart';
import '../../features/testing/presentation/screens/separated_all_tests_screen.dart';

import '../../features/testing/presentation/screens/tasks_screen.dart';
import '../../features/testing/presentation/screens/profile_screen.dart';
import '../../features/testing/presentation/screens/settings_screen.dart';

import '../../features/testing/presentation/screens/online_tests_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/informatics',
      name: 'informatics',
      builder: (_, __) => const ColumnInformaticsScreen(),
    ),
    GoRoute(
      path: '/math',
      name: 'math',
      builder: (_, __) => const ListViewMathScreen(),
    ),
    GoRoute(
      path: '/all',
      name: 'all_tests',
      builder: (_, __) => const SeparatedAllTestsScreen(),
    ),
    GoRoute(
      path: '/tasks',
      name: 'tasks',
      builder: (_, __) => const TasksScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (_, __) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (_, __) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/online',
      name: 'online_tests',
      builder: (_, __) => const OnlineTestsScreen(),
    ),
  ],
);
