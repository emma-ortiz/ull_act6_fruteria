import 'package:flutter/material.dart';

class PantallaPresentacion extends StatelessWidget {
  const PantallaPresentacion({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Texto de bienvenida
              const Text(
                'Bienvenido a la frutería',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              
              // Logo del negocio
              Image.network(
                'https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/olivos.jpg',
                height: 150, // Tamaño considerable
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              
              // Nombre del negocio grande
              Text(
                'Olivos Verdes',
                style: theme.textTheme.displayLarge,
              ),
              const SizedBox(height: 10),
              
              // Subtítulo
              const Text(
                'Compra tus frutas favoritas y de temporada',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const Spacer(), // Empuja los botones hacia abajo
              
              // Botón Iniciar Sesión (Verde claro, texto negro)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC8E6C9), // Verde claro
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/inicio');
                  },
                  child: const Text('Iniciar sesión', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 15),
              
              // Botón Crear Cuenta (Rosa claro, texto negro)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF8BBD0), // Rosa claro
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/crear_cuenta');
                  },
                  child: const Text('Crear cuenta', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}