import 'package:flutter/material.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    const Color verdePrincipal = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Olivos Verdes',
          style: TextStyle(fontSize: 14, color: verdePrincipal),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: verdePrincipal),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Título centrado grande y verde
            const Center(
              child: Text(
                'Inicio de Sesión',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: verdePrincipal),
              ),
            ),
            const SizedBox(height: 40),
            
            // Casilla Correo
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'correo',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 15),
            
            // Casilla Contraseña
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'contraseña',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 30),
            
            // Botón Continuar centrado color verde
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: verdePrincipal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  elevation: 0,
                ),
                onPressed: () {
                  // Acción de continuar
                },
                child: const Text('continuar', style: TextStyle(fontSize: 18)),
              ),
            ),
            const SizedBox(height: 20),
            
            // Botón/Texto ¿No tienes cuenta?
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/crear_cuenta');
              },
              child: const Text(
                '¿No tienes cuenta? Crea una aquí',
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}