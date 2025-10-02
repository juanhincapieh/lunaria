import 'package:flutter/material.dart';
import 'ciclo.dart';

class EmpleoScreen extends StatefulWidget {
  const EmpleoScreen({super.key});

  @override
  State<EmpleoScreen> createState() => _EmpleoScreenState();
}

class _EmpleoScreenState extends State<EmpleoScreen> {
  String? opcionSeleccionada;

  final List<String> ocupaciones = [
    "Estudiante",
    "Empleado",
    "Freelancer",
    "Emprendedor",
    "No tengo ocupación en estos momentos"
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
              const SizedBox(height: 40),
              const Text(
                "¿A qué te dedicas?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de opciones
              ...ocupaciones.map((opcion) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: opcionSeleccionada == opcion
                          ? const Color(0xFF5B3256) // activo
                          : const Color(0xFFD8C1BD), // inactivo
                      foregroundColor: opcionSeleccionada == opcion
                          ? Colors.white
                          : const Color(0xFF5B3256),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        opcionSeleccionada = opcion;
                      });
                    },
                    child: Text(opcion),
                  ),
                );
              }),
              const Spacer(),

              // Botón continuar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: opcionSeleccionada == null
                      ? Colors.grey // deshabilitado
                      : const Color(0xFF5B3256),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CicloScreen()),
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CicloScreen()),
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
