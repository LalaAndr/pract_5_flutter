import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/tasks_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/task_table.dart';
import '../widgets/task_form.dart';

enum ViewState { list, form }

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  ViewState _view = ViewState.list;

  void _toForm() => setState(() => _view = ViewState.form);
  void _toList() => setState(() => _view = ViewState.list);

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);
    final userName = ref.watch(userNameProvider);

    final body = _view == ViewState.list
        ? TaskTable(
      tasks: tasks,
      onToggle: (id) => ref.read(tasksProvider.notifier).toggle(id),
      onDelete: (id) {
        final removed = ref.read(tasksProvider.notifier).delete(id);
        if (removed == null) return;

        final index = tasks.indexWhere((t) => t.id == id);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Тест "${removed.title}" удалён'),
            action: SnackBarAction(
              label: "Отменить",
              onPressed: () {
                ref
                    .read(tasksProvider.notifier)
                    .insertAt(index, removed);
              },
            ),
          ),
        );
      },
      onAddTap: _toForm,
    )
        : TaskForm(
      onSave: (title, desc, img) {
        ref.read(tasksProvider.notifier).addTask(title, desc, img);
        _toList();
      },
      onCancel: _toList,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Тесты учащихся — $userName"),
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
