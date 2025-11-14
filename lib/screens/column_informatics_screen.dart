import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ColumnInformaticsScreen extends StatefulWidget {
  const ColumnInformaticsScreen({super.key});

  @override
  State<ColumnInformaticsScreen> createState() =>
      _ColumnInformaticsScreenState();
}

class _ColumnInformaticsScreenState extends State<ColumnInformaticsScreen> {
  final _controller = TextEditingController();

  final List<_Item> _items = [
    _Item(id: 1, title: "Алгоритмы: основы"),
    _Item(id: 2, title: "Структуры данных"),
    _Item(id: 3, title: "Базы данных (SQL)"),
  ];

  void _add() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      final newId =
      _items.isEmpty ? 1 : _items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;
      _items.add(_Item(id: newId, title: text));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:
        IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Text("Информатика"),
        centerTitle: true,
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
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      hintText: "Добавить тему",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _add, child: const Text("Добавить"))
              ],
            ),
          ),

          Expanded(
            child: ListView(
              children: _items.map((e) {
                return ListTile(
                  title: Text(e.title, textAlign: TextAlign.center),
                  onTap: () {
                    setState(() => _items.remove(e));
                  },
                );
              }).toList(),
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