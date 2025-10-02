// tips.dart
import 'package:flutter/material.dart';
import 'food.dart'; // 👈 Importamos la nueva pantalla

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const azulApp = Color(0xFF6A7FDB);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Flecha atrás y título
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: azulApp),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Column(
                    children: const [
                      Text(
                        "Hoy",
                        style: TextStyle(
                          color: azulApp,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Sep 30",
                        style: TextStyle(
                          color: azulApp,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 20),

              // Botones de tips
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.6,
                  children: [
                    // 👇 Alimentación ahora abre food.dart
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const FoodScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE0E0E0),
                        foregroundColor: azulApp,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Alimentación",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const _TipButton(texto: "Emociones"),
                    const _TipButton(texto: "Sueño"),
                    const _TipButton(texto: "Ropa"),
                    const _TipButton(texto: "Trabajo"),
                    const _TipButton(texto: "Salidas"),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Texto explicativo
              const Text(
                "Tu fase hace que tu cuerpo te pida que le bajes dos rayitas a tu ritmo. "
                "Tu progesterona domina, empujando a tu cuerpo a relajarse y prepararse para lo que viene. "
                "No te exijas más y cuida lo más importante que tienes, ¡a ti misma!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Nota informativa
              const Text(
                "La información que te compartimos en Lunaria es solo con fines educativos y no reemplaza el consejo médico. "
                "Ante cualquier duda sobre tu salud, consulta a tu doctor. Puedes ver las fuentes científicas aquí.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: azulApp,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

// Botón genérico
class _TipButton extends StatelessWidget {
  final String texto;
  const _TipButton({required this.texto});

  @override
  Widget build(BuildContext context) {
    const azulApp = Color(0xFF6A7FDB);

    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE0E0E0),
        foregroundColor: azulApp,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
