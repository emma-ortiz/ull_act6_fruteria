import 'package:flutter/material.dart';

class PantallaCrearCuenta extends StatelessWidget {
  const PantallaCrearCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    const Color verdePrincipal = Color(0xFF2E7D32);
    const Color rosaAceptar = Color(0xFFF8BBD0);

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
      body: SingleChildScrollView( // Permite scroll si los campos no caben
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Título centrado en verde y más grande
              const Center(
                child: Text(
                  'Crear Cuenta',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: verdePrincipal),
                ),
              ),
              const SizedBox(height: 30),
              
              // Recuadro verde con contorno grueso
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: verdePrincipal, width: 3),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const TextField(
                      decoration: InputDecoration(labelText: 'nombre'),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      decoration: InputDecoration(labelText: 'correo'),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      obscureText: true,
                      decoration: InputDecoration(labelText: 'contraseña'),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      obscureText: true,
                      decoration: InputDecoration(labelText: 'confirmar contraseña'),
                    ),
                    const SizedBox(height: 10),
                    const TextField(
                      decoration: InputDecoration(labelText: 'dirección'),
                    ),
                    const SizedBox(height: 30),
                    
                    // Botón rosa aceptar dentro del recuadro
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: rosaAceptar,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          elevation: 0,
                        ),
                        onPressed: () {
                          // Acción de aceptar
                        },
                        child: const Text('aceptar', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}