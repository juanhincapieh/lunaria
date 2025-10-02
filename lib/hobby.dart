import 'package:flutter/material.dart';
import 'relax.dart';

class HobbyScreen extends StatefulWidget {
  const HobbyScreen({super.key});

  @override
  State<HobbyScreen> createState() => _HobbyScreenState();
}

class _HobbyScreenState extends State<HobbyScreen> {
  String? hobbySeleccionado;

  final List<String> hobbies = [
    "Salir con amigos/pareja/familia",
    "Entretenimiento en casa (películas, libros, podcast, etc)",
    "Salir a citas conmigo misma",
    "Aprender cosas nuevas (cocina, arte, deportes, etc)",
    "Viajar (viajes cortos o largos)",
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
                "¿Qué te gusta\nhacer en tu tiempo libre?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de hobbies
              ...hobbies.map((hobby) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: hobbySeleccionado == hobby
                          ? const Color(0xFF5B3256)
                          : const Color(0xFFD8C1BD),
                      foregroundColor: hobbySeleccionado == hobby
                          ? Colors.white
                          : const Color(0xFF5B3256),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        hobbySeleccionado = hobby;
                      });
                    },
                    child: Text(hobby, textAlign: TextAlign.center),
                  ),
                );
              }),

              const Spacer(),

              // Botón continuar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: hobbySeleccionado == null
                      ? Colors.grey
                      : const Color(0xFF5B3256),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (hobbySeleccionado != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RelaxScreen()),
                    );
                  }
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RelaxScreen()),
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
