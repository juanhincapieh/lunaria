import 'package:flutter/material.dart';
import 'ejercicio.dart';

class HijoScreen extends StatefulWidget {
  const HijoScreen({super.key});

  @override
  State<HijoScreen> createState() => _HijoScreenState();
}

class _HijoScreenState extends State<HijoScreen> {
  String? opcionSeleccionada;

  final List<String> opciones = [
    "¿Las plantas cuentan?",
    "Uno",
    "Dos o más",
    "Hijos peludos",
    "Ninguno"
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
                "¿Tienes algún hijo/hija?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de opciones
              ...opciones.map((opcion) {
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
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const HazEjercicioScreen())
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
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const HazEjercicioScreen())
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
