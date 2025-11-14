import 'package:flutter/material.dart';
import '../services/task_service.dart';
import '../widgets/task_table.dart';
import '../widgets/task_form.dart';
import '../models/task.dart';
import 'home_screen.dart';

enum ViewState { list, form }

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TaskService _svc = TaskService();
  ViewState _view = ViewState.list;

  void _toForm() => setState(() => _view = ViewState.form);
  void _toList() => setState(() => _view = ViewState.list);

  void _handleCreate(String title, String? desc, String? imageUrl) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: desc ?? '',
      createdAt: DateTime.now(),
      isCompleted: false,
      imageUrl:
      imageUrl ?? 'https://cdn-icons-png.flaticon.com/512/3565/3565418.png',
    );

    _svc.addTask(task);
    setState(() => _view = ViewState.list);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Тест "$title" добавлен')));
  }

  void _handleToggle(int id) {
    final index = _svc.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _svc.toggleTask(index);
    setState(() {});
  }

  void _handleDelete(int id) {
    final index = _svc.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final deleted = _svc.tasks[index];
    _svc.deleteTask(index);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Тест "${deleted.title}" удалён'),
        action: SnackBarAction(
          label: 'Отменить',
          onPressed: () {
            _svc.tasks.insert(index, deleted);
            setState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = _view == ViewState.list
        ? TaskTable(
      tasks: _svc.tasks,
      onToggle: (id) => _handleToggle(id),
      onDelete: (id) => _handleDelete(id),
      onAddTap: _toForm,
    )
        : TaskForm(
      onSave: (title, desc, imageUrl) =>
          _handleCreate(title, desc, imageUrl),
      onCancel: _toList,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Тесты учащихся"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            },
            child: const Text("Вернуться на главную"),
          ),

          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: body,
            ),
          ),
        ],
      ),
    );
  }
}