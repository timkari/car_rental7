import 'package:flutter/material.dart';

import '../cars/screens/cars_list_screen.dart';
import 'start_screen.dart';

class VerticalMenuScreen extends StatelessWidget {
  static const routeName = '/vertical';

  const VerticalMenuScreen({super.key});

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
        title: const Text('Аренда авто — маршрутизированная навигация'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          _MenuCard(
            icon: Icons.directions_car,
            title: 'Доступные автомобили',
            subtitle: 'Каталог машин для аренды',
            routeName: VerticalCarsScreen.routeName,
          ),
          _MenuCard(
            icon: Icons.assignment,
            title: 'Мои бронирования',
            subtitle: 'Текущие и завершённые аренды',
            routeName: VerticalBookingsScreen.routeName,
          ),
          _MenuCard(
            icon: Icons.info_outline,
            title: 'Советы по аренде',
            subtitle: 'Рекомендации перед заключением договора',
            routeName: VerticalTipsScreen.routeName,
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String routeName;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.pushNamed(context, routeName);
        },
      ),
    );
  }
}

class VerticalCarsScreen extends StatelessWidget {
  static const routeName = '/vertical/cars';

  const VerticalCarsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CarsListScreen();
  }
}

class VerticalBookingsScreen extends StatefulWidget {
  static const routeName = '/vertical/bookings';

  const VerticalBookingsScreen({super.key});

  @override
  State<VerticalBookingsScreen> createState() =>
      _VerticalBookingsScreenState();
}

class _VerticalBookingsScreenState extends State<VerticalBookingsScreen> {
  final List<String> _bookings = [];

  void _openAddBooking() {
    Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddBookingScreen(),
      ),
    ).then((result) {
      if (result != null && result.isNotEmpty) {
        setState(() {
          _bookings.add(result);
        });
      }
    });
  }

  void _navigateToEditBooking(int index) {
    final current = _bookings[index];

    Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => AddBookingScreen(
          initialText: current,
        ),
      ),
    ).then((updated) {
      if (updated != null && updated.isNotEmpty) {
        setState(() {
          _bookings[index] = updated;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои бронирования'),
      ),
      body: Column(
        children: [
          Expanded(
            child: _bookings.isEmpty
                ? const Center(
              child: Text(
                'Список броней пуст.\nДобавьте первую бронь.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
                : ListView.builder(
              itemCount: _bookings.length,
              itemBuilder: (context, index) {
                final booking = _bookings[index];
                return ListTile(
                  title: Text(booking),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _navigateToEditBooking(index),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Добавить бронь'),
                onPressed: _openAddBooking,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AddBookingScreen extends StatefulWidget {
  final String? initialText;

  const AddBookingScreen({super.key, this.initialText});

  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.pop(context, _controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialText != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Редактирование брони' : 'Новая бронь'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Описание брони',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                child: const Text('Сохранить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VerticalTipsScreen extends StatelessWidget {
  static const routeName = '/vertical/tips';

  const VerticalTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Советы по аренде'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Перед арендой автомобиля рекомендуется:\n\n'
              '• внимательно читать договор и условия страхования;\n'
              '• уточнять ограничения по пробегу и выезду за город;\n'
              '• осматривать автомобиль вместе с менеджером и '
              'фиксировать повреждения на фото;\n'
              '• проверять наличие аптечки, огнетушителя и знака аварийной остановки.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}