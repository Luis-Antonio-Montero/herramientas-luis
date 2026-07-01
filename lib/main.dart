import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/gender_screen.dart';
import 'screens/age_screen.dart';
import 'screens/universities_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/pokemon_screen.dart';
import 'screens/wordpress_screen.dart';
import 'screens/about_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ITLA Multi App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/gender': (_) => const GenderScreen(),
        '/age': (_) => const AgeScreen(),
        '/universities': (_) => const UniversitiesScreen(),
        '/weather': (_) => const WeatherScreen(),
        '/pokemon': (_) => const PokemonScreen(),
        '/wordpress': (_) => const WordpressScreen(),
        '/about': (_) => const AboutScreen(),
      },
    );
  }
}
