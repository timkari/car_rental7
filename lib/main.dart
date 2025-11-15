import 'package:flutter/material.dart';

import 'features/bookings/containers/bookings_container.dart';
import 'features/cars/screens/cars_list_screen.dart';

import 'features/navigation/start_screen.dart';
import 'features/navigation/horizontal_nav_screen.dart';
import 'features/navigation/vertical_menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BookingsContainer(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Car Rental App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),

        initialRoute: StartScreen.routeName,

        routes: {
          StartScreen.routeName: (context) => const StartScreen(),
          HorizontalNavScreen.routeName: (context) =>
          const HorizontalNavScreen(),
          VerticalMenuScreen.routeName: (context) =>
          const VerticalMenuScreen(),

          VerticalCarsScreen.routeName: (context) =>
          const VerticalCarsScreen(),
          VerticalBookingsScreen.routeName: (context) =>
          const VerticalBookingsScreen(),
          VerticalTipsScreen.routeName: (context) =>
          const VerticalTipsScreen(),
        },
      ),
    );
  }
}