import 'package:flutter/material.dart';
import 'column_informatics_screen.dart';

class ListViewMathScreen extends StatefulWidget {
  const ListViewMathScreen({super.key});

  @override
  State<ListViewMathScreen> createState() => _ListViewMathScreenState();
}

class _ListViewMathScreenState extends State<ListViewMathScreen> {
  final _controller = TextEditingController();
  final List<_Item> _items = [
    _Item(id: 1, title: 'Квадратные уравнения'),
    _Item(id: 2, title: 'Треугольники'),
    _Item(id: 3, title: 'Интегралы'),
  ];

  void _addItem() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;
    final newId =
    _items.isEmpty ? 1 : (_items.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1);

    setState(() {
      _items.add(_Item(id: newId, title: t));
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
        title: const Text("Математика"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => const ColumnInformaticsScreen()),
              );
            },
            child: const Text("Перейти к информатике"),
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
                      hintText: 'Добавить тему по математике',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Добавить'),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              children: _items.map((item) {
                return ListTile(
                  key: ValueKey(item.id),
                  title: Text(item.title, textAlign: TextAlign.center),
                  leading: const Icon(Icons.calculate),
                  onTap: () => _removeItem(item),
                );
              }).toList(),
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