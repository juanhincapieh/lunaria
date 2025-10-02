import 'package:flutter/material.dart';
import 'anticoncep.dart';

class CicloScreen extends StatefulWidget {
  const CicloScreen({super.key});

  @override
  State<CicloScreen> createState() => _CicloScreenState();
}

class _CicloScreenState extends State<CicloScreen> {
  String? _duracion;
  DateTime? _ultimaMenstruacion;

  final List<String> diasCiclo = [
    "21 días",
    "24 días",
    "26 días",
    "28 días",
    "30 días",
    "32 días"
  ];

  Future<void> _seleccionarFecha(BuildContext context) async {
    final DateTime? fechaSeleccionada = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      locale: const Locale("es", "ES"),
    );

    if (fechaSeleccionada != null) {
      setState(() {
        _ultimaMenstruacion = fechaSeleccionada;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6EDDF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "¿Cuánto dura tu ciclo generalmente?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                "Cuenta los días desde el primer día de tu menstruación hasta el día antes de la siguiente menstruación.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Dropdown duración ciclo
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFD8C1BD),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                hint: const Text("# días"),
                value: _duracion,
                items: diasCiclo
                    .map((dia) =>
                        DropdownMenuItem(value: dia, child: Text(dia)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _duracion = value;
                  });
                },
              ),

              const SizedBox(height: 30),
              const Text(
                "¿Cuándo inició tu última menstruación?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B3256),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // Selector de fecha
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD8C1BD),
                  foregroundColor: Colors.black87,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _seleccionarFecha(context),
                child: Text(
                  _ultimaMenstruacion == null
                      ? "DD/MM/AA"
                      : "${_ultimaMenstruacion!.day}/${_ultimaMenstruacion!.month}/${_ultimaMenstruacion!.year}",
                ),
              ),

              const Spacer(),

              // Botón continuar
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
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AnticoncepScreen()),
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

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AnticoncepScreen()),
                      );
                    },
                    child: const Text(
                      "No lo recuerdo",
                      style: TextStyle(
                        color: Color(0xFF5B3256),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AnticoncepScreen()),
                      );
                    },
                    child: const Text(
                      "Soy irregular",
                      style: TextStyle(
                        color: Color(0xFF5B3256),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
