import 'package:flutter/material.dart';
import 'hobby.dart';

class HazEjercicioScreen extends StatefulWidget {
  const HazEjercicioScreen({super.key});

  @override
  State<HazEjercicioScreen> createState() => _HazEjercicioScreenState();
}

class _HazEjercicioScreenState extends State<HazEjercicioScreen> {
  String? ejercicioSeleccionado;

  final List<String> opcionesEjercicio = [
    "No hago ejercicio",
    "1 vez a la semana",
    "2–3 veces a la semana",
    "4 veces a la semana o más",
    "Me mantengo activa caminando",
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
                "¿Cuántas veces haces ejercicio\nen la semana?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de opciones
              ...opcionesEjercicio.map((opcion) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ejercicioSeleccionado == opcion
                          ? const Color(0xFF5B3256)
                          : const Color(0xFFD8C1BD),
                      foregroundColor: ejercicioSeleccionado == opcion
                          ? Colors.white
                          : const Color(0xFF5B3256),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        ejercicioSeleccionado = opcion;
                      });
                    },
                    child: Text(opcion, textAlign: TextAlign.center),
                  ),
                );
              }),

              const Spacer(),

              // Botón continuar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ejercicioSeleccionado == null
                      ? Colors.grey
                      : const Color(0xFF5B3256),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (ejercicioSeleccionado != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HobbyScreen()),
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
                    MaterialPageRoute(builder: (context) => const HobbyScreen()),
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
