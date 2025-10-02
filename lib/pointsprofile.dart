import 'package:flutter/material.dart';

class PointsProfileScreen extends StatelessWidget {
  const PointsProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color moradoOscuro = Color(0xFF5B3256);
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
              // Header con botón de regreso
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // Sección de puntos
              Column(
                children: [
                  const Text(
                    "Tienes",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.favorite, color: moradoOscuro, size: 40),
                      SizedBox(width: 8),
                      Text(
                        "10",
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: moradoOscuro,
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    "Puntos",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Texto explicativo
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "¡Recibe beneficios a cambio de tus puntos acumulados!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Botones de beneficios
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    _BenefitCard(
                      title: "Recibe cupones de descuento en nuestra tienda de ropa íntima",
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    _BenefitCard(
                      title: "Obtén gratis una asesoría con un estilista de moda especializado en cuerpos diversos",
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Bottom Navigation Bar
              Container(
                decoration: const BoxDecoration(
                  color: moradoOscuro,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _BottomNavItem(label: "Home"),
                    _BottomNavItem(label: "Mi ciclo"),
                    _BottomNavItem(label: "Tips"),
                    _BottomNavItem(label: "Perfil", selected: true),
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

class _BenefitCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _BenefitCard({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const Color moradoOscuro = Color(0xFF5B3256);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: moradoOscuro,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Leer más",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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