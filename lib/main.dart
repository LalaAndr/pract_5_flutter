import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/column_informatics_screen.dart';
import 'screens/listview_math_screen.dart';
import 'screens/separated_all_tests_screen.dart';
import 'screens/tasks_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Тестирование учащихся',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

// Итоговая навигация: 5 вкладок = практики 3–5 в одном приложении
class _HomePageState extends State<HomePage> {
  int _current = 0;
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      HomeScreen(),                 // Практика 3: базовые виджеты + тема
      ColumnInformaticsScreen(),    // Практика 4: Column + Scroll (+ add/delete + Key)
      ListViewMathScreen(),         // Практика 4: ListView (+ add/delete + Key)
      SeparatedAllTestsScreen(),    // Практика 4: ListView.separated (+ add/delete + Key)
      TasksScreen(),             // Практика 5: список тестов (чекбокс + свайп-удаление + undo + форма)
    ];

    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData.dark(),
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Тестирование учащихся'),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: _dark ? 'Светлая тема' : 'Тёмная тема',
              onPressed: () => setState(() => _dark = !_dark),
              icon: Icon(_dark ? Icons.wb_sunny_outlined : Icons.nightlight_round),
            ),
          ],
        ),
        body: pages[_current],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _current,
          onTap: (i) => setState(() => _current = i),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
            BottomNavigationBarItem(icon: Icon(Icons.computer), label: 'Инфо (Column)'),
            BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Мат (ListView)'),
            BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Все (Separated)'),
            BottomNavigationBarItem(icon: Icon(Icons.task_alt), label: 'Задачи'),
          ],
        ),
      ),
    );
  }
}
