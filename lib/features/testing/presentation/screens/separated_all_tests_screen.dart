import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/all_tests_provider.dart';
import '../providers/informatics_provider.dart';
import '../providers/math_provider.dart';
import '../../domain/models/topic.dart';

class SeparatedAllTestsScreen extends ConsumerStatefulWidget {
  const SeparatedAllTestsScreen({super.key});

  @override
  ConsumerState<SeparatedAllTestsScreen> createState() =>
      _SeparatedAllTestsScreenState();
}

class _SeparatedAllTestsScreenState
    extends ConsumerState<SeparatedAllTestsScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final tests = ref.watch(allTestsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Все тесты"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () => context.push('/tasks'),
            child: const Text("Перейти к заданиям"),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      hintText: "Добавить новую тему",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTopic,
                  child: const Text("Добавить"),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: tests.length,
              itemBuilder: (_, i) {
                final Topic t = tests[i];

                return ListTile(
                  title: Text(t.title, textAlign: TextAlign.center),
                  onTap: () {
                    final lower = t.title.toLowerCase();

                    if (lower.contains("алг") ||
                        lower.contains("инф") ||
                        lower.contains("структ") ||
                        lower.contains("sql") ||
                        lower.contains("бд")) {
                      ref.read(informaticsProvider.notifier).remove(t.id);
                    } else {
                      ref.read(mathProvider.notifier).remove(t.id);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addTopic() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final lower = text.toLowerCase();

    if (lower.startsWith("инф")) {
      ref.read(informaticsProvider.notifier).add(text);
    } else if (lower.startsWith("мат")) {
      ref.read(mathProvider.notifier).add(text);
    } else {
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Выберите категорию"),
          content: Text('В какую категорию добавить тему «$text»?'),
          actions: [
            TextButton(
              onPressed: () {
                ref.read(informaticsProvider.notifier).add(text);
                Navigator.pop(context);
              },
              child: const Text("Информатика"),
            ),
            TextButton(
              onPressed: () {
                ref.read(mathProvider.notifier).add(text);
                Navigator.pop(context);
              },
              child: const Text("Математика"),
            ),
          ],
        ),
      );
    }

    _controller.clear();
  }
}
