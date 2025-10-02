import 'package:flutter/material.dart';
import 'departamento_screen.dart';

class WarningScreen extends StatelessWidget {
  const WarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6EDDF),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Imagen (usa la tuya en assets)
                Image.asset(
                  "assets/warning.png", // 👈 asegúrate de agregar la mariposa aquí
                  height: 180,
                ),
                const SizedBox(height: 20),

                const Text(
                  "¡Importante!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE48C8C),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                const Text(
                  "El contenido de esta app no reemplaza los diagnósticos profesionales. "
                  "Buscamos ser una ayuda complementaria para tu día a día. "
                  "Consulta con tu doctor/a de ser necesario.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B3256),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // 👇 Navega a la pantalla de Departamento
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const DepartamentoScreen()),
                    );
                  },
                  child: const Text(
                    "Entendido",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
