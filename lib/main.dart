import 'package:flutter/material.dart';
import 'mis_pantallas/pantalla_presentacion.dart';
import 'mis_pantallas/pantalla_inicio.dart';
import 'mis_pantallas/pantalla_crear_cuenta.dart';

void main() {
  runApp(const OlivosVerdesApp());
}

class OlivosVerdesApp extends StatelessWidget {
  const OlivosVerdesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos una paleta de colores armónica basada en la solicitud
    const Color verdeClaro = Color(0xFFC8E6C9);
    const Color rosaClaro = Color(0xFFF8BBD0);
    const Color verdeTexto = Color(0xFF2E7D32);

    return MaterialApp(
      title: 'Olivos Verdes',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: verdeTexto,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: rosaClaro,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: verdeTexto),
          titleMedium: TextStyle(fontSize: 18, color: Colors.black54),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black),
        ),
      ),
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaPresentacion(),
        '/inicio': (context) => const PantallaInicio(),
        '/crear_cuenta': (context) => const PantallaCrearCuenta(),
      },
    );
  }
}