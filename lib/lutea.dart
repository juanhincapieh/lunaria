import 'package:flutter/material.dart';
import 'tips.dart';
import 'points.dart';

class LuteaScreen extends StatefulWidget {
  const LuteaScreen({super.key});

  @override
  State<LuteaScreen> createState() => _LuteaScreenState();
}

class _LuteaScreenState extends State<LuteaScreen> {
  @override
  Widget build(BuildContext context) {
    const azulApp = Color(0xFF6A7FDB);

    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ícono
                Image.asset(
                  "assets/lutea.png", // 👈 asegúrate de agregar la mariposa aquí
                  height: 180,
                ),
            const SizedBox(height: 20),

            // Título
            const Text(
              "Estás en fase lútea",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: azulApp,
              ),
            ),
            const SizedBox(height: 20),

            // Texto principal
            const Text(
              "Escucha tu cuerpo:\ndescansa más y abraza tu calma interior.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: azulApp,
              ),
            ),
            const SizedBox(height: 20),

            // Texto secundario
            const Text(
              "En esta fase: Se prepara el útero para un posible embarazo y pueden aparecer cambios de ánimo.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: azulApp,
              ),
            ),
            const SizedBox(height: 30),

            // Botón tips
            ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TipsScreen(),
                    ),
                  );
                },
              style: ElevatedButton.styleFrom(
                backgroundColor: azulApp,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "TIPS PARA HOY",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PointsScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: azulApp,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Continuar",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}