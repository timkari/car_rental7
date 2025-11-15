import 'package:flutter/material.dart';
import 'start_screen.dart';

class HorizontalNavScreen extends StatefulWidget {
  static const routeName = '/horizontal';

  const HorizontalNavScreen({super.key});

  @override
  State<HorizontalNavScreen> createState() => _HorizontalNavScreenState();
}

class _HorizontalNavScreenState extends State<HorizontalNavScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    _HorizontalHomePage(),
    _HorizontalBookingsPage(),
    _HorizontalFavoritesPage(),
    _HorizontalTipsPage(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              StartScreen.routeName,
            );
          },
        ),
        title: const Text('Аренда авто — страничная навигация'),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Брони',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Избранное',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Советы',
          ),
        ],
      ),
    );
  }
}

class _HorizontalHomePage extends StatelessWidget {
  const _HorizontalHomePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'Подбор автомобиля для аренды',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        ListTile(
          leading: Icon(Icons.directions_car),
          title: Text('Эконом-класс'),
          subtitle: Text('Дешёвые и надёжные авто для города'),
        ),
        ListTile(
          leading: Icon(Icons.directions_car_filled),
          title: Text('Комфорт'),
          subtitle: Text('Оптимальный вариант для поездок по области'),
        ),
        ListTile(
          leading: Icon(Icons.star),
          title: Text('Премиум'),
          subtitle: Text('Для деловых встреч и мероприятий'),
        ),
      ],
    );
  }
}

class _HorizontalBookingsPage extends StatelessWidget {
  const _HorizontalBookingsPage();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Здесь может отображаться список\nтекущих бронирований автомобиля',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}

class _HorizontalFavoritesPage extends StatelessWidget {
  const _HorizontalFavoritesPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'Избранные автомобили',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        ListTile(
          leading: Icon(Icons.favorite),
          title: Text('BMW 3 Series'),
          subtitle: Text('Премиум, автомат'),
        ),
        ListTile(
          leading: Icon(Icons.favorite),
          title: Text('Toyota Corolla'),
          subtitle: Text('Эконом, автомат'),
        ),
      ],
    );
  }
}

class _HorizontalTipsPage extends StatelessWidget {
  const _HorizontalTipsPage();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Text(
        'Советы по аренде автомобиля:\n\n'
            '• сравнивайте условия страхования у разных компаний;\n'
            '• осматривайте кузов и салон при получении авто;\n'
            '• уточняйте размер залога и франшизы по КАСКО;\n'
            '• возвращайте автомобиль с тем же уровнем топлива.',
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}