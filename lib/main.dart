import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/programacion_screen.dart';
import 'screens/disenio_screen.dart';
import 'screens/redes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplicación Nurena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/programacion': (context) => const ProgramacionScreen(),
        '/disenio': (context) => const DisenioScreen(),
        '/redes': (context) => const RedesScreen(),
      },
    );
  }
}
