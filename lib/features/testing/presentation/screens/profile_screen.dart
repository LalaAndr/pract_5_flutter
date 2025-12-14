import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/user_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.text = ref.read(userNameProvider);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(userNameProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Профиль пользователя"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Текущее имя:",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            /// Поле ввода имени
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Новое имя пользователя",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            /// Сохранить имя
            ElevatedButton(
              onPressed: () {
                final newName = _controller.text.trim();
                if (newName.isEmpty) return;
                ref.read(userNameProvider.notifier).update(newName);
              },
              child: const Text("Сохранить"),
            ),

            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),

            /// 🔥 КНОПКА НАСТРОЕК (ВОТ ОНА)
            ElevatedButton.icon(
              onPressed: () {
                context.push('/settings');
              },
              icon: const Icon(Icons.settings),
              label: const Text("Настройки"),
            ),
          ],
        ),
      ),
    );
  }
}
