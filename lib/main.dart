import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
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
      title: 'TOOLBOX — Kit multifunción',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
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
