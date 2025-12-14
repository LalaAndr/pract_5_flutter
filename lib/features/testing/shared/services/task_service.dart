import '../../domain/models/task.dart';

class TaskService {
  final List<Task> _tasks = [];

  TaskService() {
    _initDefaultTasks();
  }

  void _initDefaultTasks() {
    _tasks.addAll([
      Task(
        id: 1,
        title: 'Основы информатики',
        description: 'Тест по базовым понятиям и алгоритмам',
        createdAt: DateTime.now(),
        isCompleted: false,
        imageUrl: getImageUrlById(1),
      ),
      Task(
        id: 2,
        title: 'Квадратные уравнения',
        description: 'Задачи по математическому анализу',
        createdAt: DateTime.now(),
        isCompleted: false,
        imageUrl: getImageUrlById(2),
      ),
      Task(
        id: 3,
        title: 'Логические выражения',
        description: 'Практика по булевой алгебре',
        createdAt: DateTime.now(),
        isCompleted: false,
        imageUrl: getImageUrlById(3),
      ),
      Task(
        id: 4,
        title: 'Системы счисления',
        description: 'Преобразования и переводы чисел',
        createdAt: DateTime.now(),
        isCompleted: false,
        imageUrl: getImageUrlById(4),
      ),
      Task(
        id: 5,
        title: 'Графики функций',
        description: 'Визуализация и анализ математических зависимостей',
        createdAt: DateTime.now(),
        isCompleted: false,
        imageUrl: getImageUrlById(5),
      ),
    ]);
  }

  String getImageUrlById(int id) {
    switch (id) {
      case 1:
        return 'https://cdn-icons-png.flaticon.com/512/2920/2920277.png';
      case 2:
        return 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png';
      case 3:
        return 'https://cdn-icons-png.flaticon.com/512/1281/1281161.png';
      case 4:
        return 'https://cdn-icons-png.flaticon.com/512/236/236832.png';
      case 5:
        return 'https://cdn-icons-png.flaticon.com/512/1828/1828884.png';
      default:
        return 'https://cdn-icons-png.flaticon.com/512/3565/3565418.png';
    }
  }

  List<Task> get tasks => _tasks;

  void addTask(Task task) {
    final taskWithImage = task.copyWith(
      imageUrl: getImageUrlById(task.id),
    );
    _tasks.add(taskWithImage);
  }

  void toggleTask(int index) {
    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
  }
}
