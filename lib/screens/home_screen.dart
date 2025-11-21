import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../state/user_state_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserStateProvider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Главная — ${user.userName}"),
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
                  'Добро пожаловать, ${user.userName}!',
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
                _navBtn(context, '/informatics', 'Информатика (Column)'),
                _navBtn(context, '/math', 'Математика (ListView)'),
                _navBtn(context, '/all', 'Все тесты (Separated)'),
                _navBtn(context, '/tasks', 'Задания / Тесты'),
                _navBtn(context, '/profile', 'Профиль пользователя'),
              ],
            ),
          ),
        ),

        placeholder: (_, __) =>
        const Center(child: CircularProgressIndicator()),
        errorWidget: (_, __, ___) =>
        const Center(child: Icon(Icons.error, size: 60)),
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
