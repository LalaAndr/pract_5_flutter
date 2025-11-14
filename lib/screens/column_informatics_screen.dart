import 'package:flutter/material.dart';
import 'listview_math_screen.dart';

class ColumnInformaticsScreen extends StatefulWidget {
  const ColumnInformaticsScreen({super.key});

  @override
  State<ColumnInformaticsScreen> createState() =>
      _ColumnInformaticsScreenState();
}

class _ColumnInformaticsScreenState extends State<ColumnInformaticsScreen> {
  final _controller = TextEditingController();
  final List<_Item> _items = [
    _Item(id: 1, title: 'Алгоритмы: основы'),
    _Item(id: 2, title: 'Структуры данных'),
    _Item(id: 3, title: 'Базы данных (SQL)'),
  ];

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final newId = _items.isEmpty
        ? 1
        : _items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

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
        title: const Text("Информатика"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ListViewMathScreen()),
              );
            },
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
                      hintText: 'Добавить тему по информатике',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addItem, child: const Text('Добавить')),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: _items.map((item) {
                  return GestureDetector(
                    onTap: () => _removeItem(item),
                    child: Container(
                      margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        border: Border.all(color: Colors.indigo),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(item.title, textAlign: TextAlign.center),
                    ),
                  );
                }).toList(),
              ),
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