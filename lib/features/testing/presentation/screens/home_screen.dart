import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../providers/user_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userNameProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Главная — $userName"),
        centerTitle: true,
      ),
      body: CachedNetworkImage(
        imageUrl:
        'https://avatars.mds.yandex.net/i?id=6f8ddd2079388cfe000472c661f7d149_l-8350745-images-thumbs&n=13',
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
              opacity: 0.25,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.school, size: 80, color: Colors.indigo),
                const SizedBox(height: 20),

                Text(
                  'Добро пожаловать, $userName!',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),
                const Text(
                  'Тестирование учащихся по\nинформатике и математике',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 30),
                _navBtn(context, '/informatics', 'Информатика'),
                _navBtn(context, '/math', 'Математика'),
                _navBtn(context, '/online', 'Онлайн-тесты (API)'),
                _navBtn(context, '/all', 'Все тесты'),
                _navBtn(context, '/tasks', 'Задания'),
                _navBtn(context, '/profile', 'Профиль'),
              ],
            ),
          ),
        ),
        placeholder: (_, __) => const Center(child: CircularProgressIndicator()),
        errorWidget: (_, __, ___) => const Center(child: Icon(Icons.error, size: 60)),
      ),
    );
  }

  Widget _navBtn(BuildContext context, String route, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        onPressed: () => context.push(route),
        child: Text(text),
      ),
    );
  }
}
