import 'package:flutter/material.dart';
import 'package:lunaria/hijo.dart';

class EnfermedadScreen extends StatefulWidget {
  const EnfermedadScreen({super.key});

  @override
  State<EnfermedadScreen> createState() => _EnfermedadScreenState();
}

class _EnfermedadScreenState extends State<EnfermedadScreen> {
  String? enfermedadSeleccionada;

  final List<String> enfermedades = [
    "Ninguno",
    "Endometriosis",
    "SOP",
    "Ansiedad",
    "Trastornos alimenticios",
    "Cáncer de mama",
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
                "¿Te han diagnosticado alguno?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Botones de enfermedades
              ...enfermedades.map((enfermedad) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: enfermedadSeleccionada == enfermedad
                          ? const Color(0xFF5B3256)
                          : const Color(0xFFD8C1BD),
                      foregroundColor: enfermedadSeleccionada == enfermedad
                          ? Colors.white
                          : const Color(0xFF5B3256),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        enfermedadSeleccionada = enfermedad;
                      });
                    },
                    child: Text(enfermedad),
                  ),
                );
              }),

              const Spacer(),

              // Botón continuar
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: enfermedadSeleccionada == null
                      ? Colors.grey
                      : const Color(0xFF5B3256),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const HijoScreen())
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
                      MaterialPageRoute(builder: (context) => const HijoScreen())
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
