import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/online_provider.dart';

class OnlineTestsScreen extends ConsumerWidget {
  const OnlineTestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(onlineTestsProvider);
    final categories = ref.watch(onlineCategoriesProvider);
    final mathCalc = ref.watch(mathCalculationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Онлайн-тесты (API)'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===== КНОПКИ ЗАГРУЗКИ =====
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () =>
                      ref.read(onlineTestsProvider.notifier).loadInformatics(),
                  child: const Text('Информатика (Trivia API)'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      ref.read(onlineTestsProvider.notifier).loadMath(),
                  child: const Text('Математика (Trivia API)'),
                ),
                OutlinedButton(
                  onPressed: () =>
                      ref.read(onlineCategoriesProvider.notifier).load(),
                  child: const Text('Категории (Trivia API)'),
                ),
                OutlinedButton(
                  onPressed: () =>
                      ref.read(mathCalculationsProvider.notifier).random(),
                  child: const Text('Случайное выражение (MathJS)'),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// ===== КАТЕГОРИИ =====
            categories.when(
              data: (list) => list.isEmpty
                  ? const SizedBox.shrink()
                  : Text(
                'Категории: ${list.take(5).join(', ')}...',
                style: const TextStyle(fontSize: 12),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) =>
                  Text('Ошибка загрузки категорий: $e'),
            ),

            const SizedBox(height: 8),

            /// ===== РЕЗУЛЬТАТ MathJS =====
            mathCalc.when(
              data: (value) => value == null
                  ? const SizedBox.shrink()
                  : Card(
                color: Colors.blueGrey.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) =>
                  Text('Ошибка вычисления: $e'),
            ),

            const SizedBox(height: 8),
            const Divider(),

            /// ===== СПИСОК ВОПРОСОВ =====
            Expanded(
              child: questions.when(
                data: (list) {
                  if (list.isEmpty) {
                    return const Center(
                      child: Text(
                        'Нажмите кнопку загрузки, чтобы получить вопросы из API.',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) =>
                    const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final q = list[index];
                      return ListTile(
                        title: Text(q.question),
                        subtitle: Text(
                          'Категория: ${q.category} | Сложность: ${q.difficulty}',
                        ),
                        onTap: () {
                          // Демонстрация сетевого запроса MathJS
                          ref
                              .read(mathCalculationsProvider.notifier)
                              .calculate('${index + 2} * 3');
                        },
                      );
                    },
                  );
                },
                loading: () =>
                const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: Text('Ошибка загрузки вопросов: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
