import 'package:flutter/material.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const azulApp = Color(0xFF6A7FDB);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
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

              // Texto introductorio
              const Text(
                "Tu cuerpo pide más calorías y nutrientes para formar el endometrio (de ahí los antojos, sobre todo de carbs). "
                "Además, eres más sensible a los picos de glucosa, que pueden dejarte cansada.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),

              // Tarjetas de tips
              Expanded(
                child: ListView(
                  children: const [
                    _FoodCard(
                      titulo: "Retrasa el café 90 min después de despertar",
                      contenido:
                          "Si tomas café apenas despiertas, vas a andar alerta y ansiosa todo el día. "
                          "Si no puedes reemplazar esta bebida trata de no tomarlo con el estómago vacío para que se absorba más despacio.",
                    ),
                    SizedBox(height: 15),
                    _FoodCard(
                      titulo: "Come un poco más de lo normal",
                      contenido:
                          "Tu metabolismo se acelera porque tu cuerpo necesita más energía. "
                          "Si no le das lo que necesita, entra en modo 'guardar grasa', "
                          "te pone de mal humor y empeoran los síntomas del SPM. "
                          "Aumenta los alimentos ricos en fibra como vegetales de raíz, granos integrales y/o legumbres.",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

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
            ],
          ),
        ),
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final String titulo;
  final String contenido;

  const _FoodCard({required this.titulo, required this.contenido});

  @override
  Widget build(BuildContext context) {
    const azulApp = Color(0xFF6A7FDB);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: azulApp.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: azulApp,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            contenido,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Icon(Icons.favorite_border, color: azulApp, size: 18),
              SizedBox(width: 8),
              Text(
                "Me funcionó",
                style: TextStyle(
                  color: azulApp,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
