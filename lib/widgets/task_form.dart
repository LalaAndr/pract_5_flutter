import 'package:flutter/material.dart';

class TaskForm extends StatefulWidget {
  final void Function(String title, String? description, String? imageUrl) onSave;
  final VoidCallback onCancel;

  const TaskForm({
    super.key,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _imageUrl = TextEditingController();

  void _submit() {
    final t = _title.text.trim();
    final d = _desc.text.trim();
    final img = _imageUrl.text.trim();

    if (t.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите название теста')),
      );
      return;
    }

    widget.onSave(
      t,
      d.isEmpty ? null : d,
      img.isEmpty ? null : img,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(
              labelText: 'Название теста*',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _desc,
            decoration: const InputDecoration(
              labelText: 'Описание (необязательно)',
              border: OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _imageUrl,
            decoration: const InputDecoration(
              labelText: 'Ссылка на изображение (необязательно)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.save),
                label: const Text('Сохранить'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: widget.onCancel,
                child: const Text('Отмена'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
