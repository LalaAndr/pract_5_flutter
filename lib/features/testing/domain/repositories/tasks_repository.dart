import '../../domain/models/task.dart';

abstract class TasksRepository {
  List<Task> getAll();

  void add(Task task);

  void toggleById(int id);

  Task? deleteById(int id);

  void insertAt(int index, Task task);

  String getImageUrlById(int id);
}
