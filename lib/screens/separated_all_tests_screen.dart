import 'package:flutter/material.dart';

class SeparatedAllTestsScreen extends StatefulWidget {
  const SeparatedAllTestsScreen({super.key});
  @override
  State<SeparatedAllTestsScreen> createState() => _SeparatedAllTestsScreenState();
}

class _SeparatedAllTestsScreenState extends State<SeparatedAllTestsScreen> {
  final _controller = TextEditingController();
  final List<_Item> _items = [
    _Item(id: 1, title: 'Информатика — Алгоритмы'),
    _Item(id: 2, title: 'Информатика — Базы данных'),
    _Item(id: 3, title: 'Математика — Треугольники'),
    _Item(id: 4, title: 'Математика — Интегралы'),
  ];

  void _addItem() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;
    final newId = _items.isEmpty ? 1 : (_items.map((e)=>e.id).reduce((a,b)=>a>b?a:b)+1);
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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    hintText: 'Добавить тест (инфо/математика)',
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
        const Padding(
          padding: EdgeInsets.only(bottom: 6),
          child: Text(
            'ListView.separated\nТап по элементу — удалить',
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: _items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = _items[index];
              return ListTile(
                key: ValueKey(item.id),
                leading: Icon(item.title.startsWith('Информатика') ? Icons.computer : Icons.calculate),
                title: Text(item.title, textAlign: TextAlign.center),
                onTap: () => _removeItem(item),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Item {
  final int id;
  final String title;
  const _Item({required this.id, required this.title});
}
