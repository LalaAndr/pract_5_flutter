import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/task_service.dart';
import '../widgets/task_table.dart';
import '../widgets/task_form.dart';
import '../models/task.dart';

/// Состояние экрана: список тестов или форма добавления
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

  void _create(String title, String? desc, String? img) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: desc ?? '',
      createdAt: DateTime.now(),
      isCompleted: false,
      imageUrl:
      img ?? 'https://cdn-icons-png.flaticon.com/512/3565/3565418.png',
    );

    _svc.addTask(task);
    _toList();

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Тест "$title" добавлен')));
  }

  void _toggle(int id) {
    final index = _svc.tasks.indexWhere((e) => e.id == id);
    if (index == -1) return;
    _svc.toggleTask(index);
    setState(() {});
  }

  void _delete(int id) {
    final index = _svc.tasks.indexWhere((e) => e.id == id);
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
      onToggle: _toggle,
      onDelete: _delete,
      onAddTap: _toForm,
    )
        : TaskForm(
      onSave: _create,
      onCancel: _toList,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Задания'),
        centerTitle: true,
      ),
      body: body,
    );
  }
}