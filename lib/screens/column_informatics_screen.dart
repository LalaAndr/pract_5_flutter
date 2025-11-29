import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/informatics_provider.dart';

class ColumnInformaticsScreen extends ConsumerStatefulWidget {
  const ColumnInformaticsScreen({super.key});

  @override
  ConsumerState<ColumnInformaticsScreen> createState() =>
      _ColumnInformaticsScreenState();
}

class _ColumnInformaticsScreenState
    extends ConsumerState<ColumnInformaticsScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final topics = ref.watch(informaticsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Информатика"),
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
            onPressed: () => context.push('/math'),
            child: const Text("Перейти к математике"),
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
                    ref.read(informaticsProvider.notifier).add(_controller.text);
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
                      ref.read(informaticsProvider.notifier).remove(e.id),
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
