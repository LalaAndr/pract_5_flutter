import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/math_provider.dart';

class ListViewMathScreen extends ConsumerStatefulWidget {
  const ListViewMathScreen({super.key});

  @override
  ConsumerState<ListViewMathScreen> createState() =>
      _ListViewMathScreenState();
}

class _ListViewMathScreenState extends ConsumerState<ListViewMathScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final topics = ref.watch(mathProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Математика"),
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
            onPressed: () => context.push('/informatics'),
            child: const Text("Перейти к информатике"),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Добавить тему",
                      border: OutlineInputBorder(),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    ref.read(mathProvider.notifier).add(_controller.text);
                    _controller.clear();
                  },
                  child: const Text("Добавить"),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: topics
                  .map(
                    (e) => ListTile(
                  title: Text(e.title, textAlign: TextAlign.center),
                  onTap: () =>
                      ref.read(mathProvider.notifier).remove(e.id),
                ),
              )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
