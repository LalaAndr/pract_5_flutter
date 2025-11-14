import 'package:flutter/material.dart';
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
    _Item(id: 1, title: 'Информатика — Алгоритмы'),
    _Item(id: 2, title: 'Информатика — Базы данных'),
    _Item(id: 3, title: 'Математика — Интегралы'),
  ];

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final newId =
    _items.isEmpty ? 1 : (_items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1);

    setState(() {
      _items.add(_Item(id: newId, title: text));
      _controller.clear();
    });
  }

  void _removeItem(_Item item) {
    setState(() => _items.removeWhere((e) => e.id == item.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Все тесты"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TasksScreen()),
              );
            },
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
                      hintText: 'Добавить тест',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                    onPressed: _addItem, child: const Text('Добавить')),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: _items.length,
              itemBuilder: (_, i) {
                final item = _items[i];
                return ListTile(
                  key: ValueKey(item.id),
                  leading: Icon(item.title.startsWith("Информатика")
                      ? Icons.computer
                      : Icons.calculate),
                  title: Text(item.title, textAlign: TextAlign.center),
                  onTap: () => _removeItem(item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Item {
  final int id;
  final String title;
  _Item({required this.id, required this.title});
}