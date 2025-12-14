import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/topic.dart';

part 'math_provider.g.dart';

@riverpod
class Math extends _$Math {
  @override
  List<Topic> build() {
    return const [
      Topic(id: 1, title: "Квадратные уравнения"),
      Topic(id: 2, title: "Производные"),
      Topic(id: 3, title: "Интегралы"),
    ];
  }

  void add(String title) {
    final text = title.trim();
    if (text.isEmpty) return;

    final newId = state.isEmpty
        ? 1
        : state.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

    state = [
      ...state,
      Topic(id: newId, title: text),
    ];
  }

  void remove(int id) {
    state = state.where((t) => t.id != id).toList();
  }
}
