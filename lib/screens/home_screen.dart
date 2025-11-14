import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'column_informatics_screen.dart';
import 'listview_math_screen.dart';
import 'separated_all_tests_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Главная"),
        centerTitle: true,
      ),

      body: CachedNetworkImage(
        imageUrl:
        'https://avatars.mds.yandex.net/i?id=6f8ddd2079388cfe000472c661f7d149_l-8350745-images-thumbs&n=13',
        imageBuilder: (context, provider) => Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: provider,
              fit: BoxFit.cover,
              opacity: 0.25,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.school, size: 80, color: Colors.blueAccent),
                const SizedBox(height: 20),

                const Text(
                  'Тестирование учащихся по\nинформатике и математике',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ColumnInformaticsScreen()),
                    );
                  },
                  child: const Text("Перейти к информатике"),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ListViewMathScreen()),
                    );
                  },
                  child: const Text("Перейти к математике"),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SeparatedAllTestsScreen()),
                    );
                  },
                  child: const Text("Список всех тестов"),
                ),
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
}