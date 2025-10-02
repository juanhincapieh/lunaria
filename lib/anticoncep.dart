import 'package:flutter/material.dart';
import 'enfermedad.dart'; // 👈 Importa la nueva pantalla

class AnticoncepScreen extends StatefulWidget {
  const AnticoncepScreen({super.key});

  @override
  State<AnticoncepScreen> createState() => _AnticoncepScreenState();
}

class _AnticoncepScreenState extends State<AnticoncepScreen> {
  String? metodoSeleccionado;

  final List<String> metodos = [
    "No uso ninguno",
    "Condón",
    "Pastillas",
    "Anillo hormonal",
    "Cirugía",
    "Implante"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6EDDF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                "¿Usas algún método anticonceptivo?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de métodos
              ...metodos.map((metodo) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: metodoSeleccionado == metodo
                          ? const Color(0xFF5B3256)
                          : const Color(0xFFD8C1BD),
                      foregroundColor: metodoSeleccionado == metodo
                          ? Colors.white
                          : const Color(0xFF5B3256),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        metodoSeleccionado = metodo;
                      });
                    },
                    child: Text(metodo),
                  ),
                );
              }),

              const Spacer(),

              // Botón continuar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: metodoSeleccionado == null
                      ? Colors.grey
                      : const Color(0xFF5B3256),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: metodoSeleccionado == null
                    ? null
                    : () {
                        // 👉 Navega a enfermedad.dart
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EnfermedadScreen(),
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

              TextButton(
                onPressed: () {
                  // Caso "Prefiero no contestar"
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EnfermedadScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Prefiero no contestar",
                  style: TextStyle(
                    color: Color(0xFF5B3256),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
