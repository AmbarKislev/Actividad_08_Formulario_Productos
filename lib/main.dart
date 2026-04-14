import 'package:flutter/material.dart';

import 'inicio.dart';
import 'capturaproductos.dart';
import 'verproductos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Datos de Productos de Cafetería',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          primary: Colors.brown.shade800,
          secondary: Colors.amber,
          surface: Colors.orange.shade50,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.brown.shade800,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown.shade600,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        useMaterial3: true,
      ),
      // Configuración de rutas nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
        '/capturar': (context) => const CapturaProductos(),
        '/ver': (context) => const VerProductos(),
      },
    );
  }
}
