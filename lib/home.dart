import 'package:flutter/material.dart';
import 'pointsprofile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color moradoOscuro = Color(0xFF5B3256);
    const Color azulMariposa = Color(0xFF5E7BC4);
    const Color fondoGradientTop = Color(0xFFFDF2F3);
    const Color fondoGradientBottom = Color(0xFFE9A3A5);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [fondoGradientTop, fondoGradientBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 🔹 Encabezado con fecha y puntos
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Botón menú hamburguesa
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.black87),
                      onPressed: () {},
                    ),

                    // Fecha
                    Column(
                      children: const [
                        Text(
                          "Hoy",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          "Sep 30",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),

                    // Corazón con puntos
                    // Corazón con puntos - Hacer clickeable
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PointsProfileScreen()),
                        );
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.favorite, color: Colors.black87, size: 20),
                          SizedBox(width: 4),
                          Text(
                            "10",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 Imagen mariposa + nombre
              Column(
                children: [
                  Image.asset(
                    "assets/lutea.png", // 👈 agrega tu mariposa en assets
                    height: 120,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Polilla lútea",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: azulMariposa,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Pregunta principal
              const Text(
                "¿En qué piensas hoy?",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // 🔹 Tarjeta journaling
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: moradoOscuro,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Tus pensamientos son más poderosos de lo que crees, continúa tu journaling aquí",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Sección panty favorita
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        "Todas tenemos nuestra panty favorita que nos hace sentir cómodas, ¡hoy es el día de usarla!",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Image.asset(
                      "assets/panty.png", // 👈 agrega tu imagen de panty
                      height: 50,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Sección comunidad
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Text(
                        "Lo que otras mujeres pensaron hoy",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: moradoOscuro,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      width: 160,
                      child: const Text(
                        "Somos una tribu que comparte sus experiencias con otras. ¡Recuerda que no estás sola!\n\nClick aquí",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          height: 1.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // 🔹 Bottom Navigation Bar
              Container(
                decoration: const BoxDecoration(
                  color: moradoOscuro,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _BottomNavItem(label: "Home", selected: true),
                    _BottomNavItem(label: "Mi ciclo"),
                    _BottomNavItem(label: "Tips"),
                    _BottomNavItem(label: "Perfil"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 Widget para los items del bottom nav
class _BottomNavItem extends StatelessWidget {
  final String label;
  final bool selected;

  const _BottomNavItem({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: selected ? Colors.white : Colors.white70,
      ),
    );
  }
}
