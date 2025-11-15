import 'package:flutter/material.dart';

import 'horizontal_nav_screen.dart';
import 'vertical_menu_screen.dart';

class StartScreen extends StatelessWidget {
  static const routeName = '/';

  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Выбор типа навигации'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Выберите тип навигации\nв приложении аренды авто',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HorizontalNavScreen(),
                    ),
                  );
                },
                child: const Text('Горизонтальная (страничная)'),
              ),
            ),



            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    VerticalMenuScreen.routeName,
                  );
                },
                child: const Text('Вертикальная (маршрутизированная)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}