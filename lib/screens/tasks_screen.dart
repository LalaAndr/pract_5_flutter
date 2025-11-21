import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../services/task_service.dart';
import '../widgets/task_table.dart';
import '../widgets/task_form.dart';
import '../models/task.dart';
import '../state/user_state_provider.dart';

enum ViewState { list, form }

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TaskService _svc = GetIt.instance<TaskService>();
  ViewState _view = ViewState.list;

  void _toForm() => setState(() => _view = ViewState.form);
  void _toList() => setState(() => _view = ViewState.list);

  void _create(String title, String? desc, String? img) {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: desc ?? "",
      createdAt: DateTime.now(),
      isCompleted: false,
      imageUrl: img ??
          "https://cdn-icons-png.flaticon.com/512/3565/3565418.png",
    );

    _svc.addTask(newTask);
    _toList();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Тест "$title" добавлен')),
    );
  }

  void _toggle(int id) {
    final index = _svc.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    _svc.toggleTask(index);
    setState(() {});
  }

  void _delete(int id) {
    final index = _svc.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final removed = _svc.tasks[index];

    _svc.deleteTask(index);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Тест "${removed.title}" удалён'),
        action: SnackBarAction(
          label: "Отменить",
          onPressed: () {
            _svc.tasks.insert(index, removed);
            setState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = UserStateProvider.of(context);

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
        title: Text("Тесты учащихся — ${user.userName}"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: body,
      ),
    );
  }
}
