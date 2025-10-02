import 'package:flutter/material.dart';
import 'home.dart';

class PointsScreen extends StatelessWidget {
  const PointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const fondo = Color(0xFFF6EDDF); // beige de fondo
    const moradoOscuro = Color(0xFF5B3256); // morado de botones
    const rosa = Color(0xFFE48C8C); // rosa del título

    return Scaffold(
      backgroundColor: fondo,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Imagen de la mariposa
                Image.asset(
                  "assets/warning.png", // 👈 pon aquí la mariposa que usas
                  height: 160,
                ),
                const SizedBox(height: 20),

                // Título principal
                const Text(
                  "¡Te ganaste 10 puntos!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: rosa,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                // Texto explicativo
                const Text(
                  "Acumula puntos para recibir beneficios en nuestra tienda de ropa íntima",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                const Text(
                  "Puedes ver tus puntos acumulados en “home”",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // Botón continuar
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: moradoOscuro,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Continuar",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
