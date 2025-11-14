import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'tasks_screen.dart';

class SeparatedAllTestsScreen extends StatefulWidget {
  const SeparatedAllTestsScreen({super.key});

  @override
  State<SeparatedAllTestsScreen> createState() =>
      _SeparatedAllTestsScreenState();
}

class _SeparatedAllTestsScreenState extends State<SeparatedAllTestsScreen> {
  final _controller = TextEditingController();

  final List<_Item> _items = [
    _Item(id: 1, title: "Информатика — Алгоритмы"),
    _Item(id: 2, title: "Информатика — БД"),
    _Item(id: 3, title: "Математика — Интегралы"),
  ];

  void _add() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;

    setState(() {
      final id =
      _items.isEmpty ? 1 : _items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;
      _items.add(_Item(id: id, title: t));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:
        IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text("Все тесты"),
        centerTitle: true,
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
                    decoration: const InputDecoration(
                      hintText: "Добавить тест",
                      border: OutlineInputBorder(),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _add, child: const Text("Добавить")),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: _items.length,
              itemBuilder: (_, i) {
                final e = _items[i];
                return ListTile(
                  title: Text(e.title, textAlign: TextAlign.center),
                  onTap: () => setState(() => _items.remove(e)),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

class _Item {
  final int id;
  final String title;
  const _Item({required this.id, required this.title});
}