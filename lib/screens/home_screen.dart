import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school, size: 72),
          SizedBox(height: 16),
          Text(
            'Тестирование учащихся по\nинформатике и математике',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Виджеты, списки, работа с данными.',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
