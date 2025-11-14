import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/column_informatics_screen.dart';
import '../screens/listview_math_screen.dart';
import '../screens/separated_all_tests_screen.dart';
import '../screens/tasks_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (build, context) => const HomeScreen(),
    ),
    GoRoute(
      path: '/informatics',
      name: 'informatics',
      builder: (build, context) => const ColumnInformaticsScreen(),
    ),
    GoRoute(
      path: '/math',
      name: 'math',
      builder: (build, context) => const ListViewMathScreen(),
    ),
    GoRoute(
      path: '/all',
      name: 'all_tests',
      builder: (build, context) => const SeparatedAllTestsScreen(),
    ),
    GoRoute(
      path: '/tasks',
      name: 'tasks',
      builder: (build, context) => const TasksScreen(),
    ),
  ],
);