import 'package:flutter/material.dart';
import '../services/task_service.dart';
import '../widgets/task_table.dart';
import '../widgets/task_form.dart';
import '../models/task.dart';

enum ViewState { list, form }

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TaskService _svc = TaskService();
  ViewState _view = ViewState.list;

  @override
  void initState() {
    super.initState();
    // Демо-тесты для старта
    _svc.addTask('Информатика — Алгоритмы: основы', 'Блок-схемы, трассировка');
    _svc.addTask('Математика — Квадратные уравнения', 'Дискриминант, корни');
  }

  void _toForm() => setState(() => _view = ViewState.form);
  void _toList() => setState(() => _view = ViewState.list);

  void _handleCreate(String title, String? desc) {
    _svc.addTask(title, desc);
    setState(() => _view = ViewState.list);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Тест "$title" добавлен')));
  }

  void _handleToggle(String id) {
    _svc.toggleTask(id);
    setState(() {});
  }

  void _handleDelete(String id) {
    final rec = _svc.deleteTask(id);
    if (rec == null) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Тест "${rec.task.title}" удалён'),
        action: SnackBarAction(
          label: 'Отменить',
          onPressed: () {
            _svc.restoreAt(rec.index, rec.task);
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
      onToggle: _handleToggle,
      onDelete: _handleDelete,
      onAddTap: _toForm,
    )
        : TaskForm(onSave: _handleCreate, onCancel: _toList);

    return Scaffold(
      appBar: AppBar(title: const Text('Тесты учащихся')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: body,
      ),
    );
  }
}
