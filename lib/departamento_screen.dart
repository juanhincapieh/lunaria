import 'package:flutter/material.dart';
import 'empleo.dart';

class DepartamentoScreen extends StatefulWidget {
  const DepartamentoScreen({super.key});

  @override
  State<DepartamentoScreen> createState() => _DepartamentoScreenState();
}

class _DepartamentoScreenState extends State<DepartamentoScreen> {
  String? _departamento = "Antioquia";
  String? _ciudad = "Medellín";

  final List<String> departamentos = ["Antioquia", "Cundinamarca", "Valle", "Santander"];
  final Map<String, List<String>> ciudades = {
    "Antioquia": ["Medellín", "Envigado", "Bello"],
    "Cundinamarca": ["Bogotá", "Soacha"],
    "Valle": ["Cali", "Palmira"],
    "Santander": ["Bucaramanga", "Girón"],
  };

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
                "¿Dónde vives?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
              ),
              const SizedBox(height: 30),

              // 🔹 Dropdown de Departamento
              const Text(
                "Departamento",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _departamento,
                decoration: _decoracion(),
                items: departamentos
                    .map((dep) =>
                        DropdownMenuItem(value: dep, child: Text(dep)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _departamento = value;
                    _ciudad = ciudades[value]!.first;
                  });
                },
              ),
              const SizedBox(height: 20),

              // 🔹 Dropdown de Ciudad
              const Text(
                "Ciudad / Municipio",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _ciudad,
                decoration: _decoracion(),
                items: ciudades[_departamento]!
                    .map((ciu) =>
                        DropdownMenuItem(value: ciu, child: Text(ciu)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _ciudad = value;
                  });
                },
              ),
              const Spacer(),

              // Botones
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B3256),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EmpleoScreen()),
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
                      MaterialPageRoute(builder: (context) => const EmpleoScreen())
                    );
                },
                child: const Text(
                  "Prefiero no contestar",
                  style: TextStyle(
                    color: Color(0xFF5B3256),
                    decoration: TextDecoration.underline,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _decoracion() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFD8C1BD),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
