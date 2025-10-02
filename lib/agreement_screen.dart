import 'package:flutter/material.dart';
import 'warning.dart'; // 👈 importa la pantalla de Warning

class AgreementScreen extends StatefulWidget {
  const AgreementScreen({super.key});

  @override
  State<AgreementScreen> createState() => _AgreementScreenState();
}

class _AgreementScreenState extends State<AgreementScreen> {
  bool acceptTerms = false;
  bool acceptHealthPolicy = false;

  @override
  Widget build(BuildContext context) {
    final bool canContinue = acceptTerms && acceptHealthPolicy;

    return Scaffold(
      backgroundColor: const Color(0xFFF6EDDF),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/warning.png", // 👈 asegúrate de poner la mariposa en assets
                  height: 160,
                ),
                const SizedBox(height: 20),

                const Text(
                  "Este es un espacio seguro",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE48C8C),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                const Text(
                  "Tus datos te pertenecen, punto.\n"
                  "Solo tú tienes control total de tus datos mientras nosotros nos encargamos de cuidar tu privacidad.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 24),
                Divider(color: Color(0xFFE48C8C), thickness: 1),

                const SizedBox(height: 16),

                // ✅ Checkbox 1
                CheckboxListTile(
                  value: acceptTerms,
                  activeColor: const Color(0xFF5B3256),
                  onChanged: (value) {
                    setState(() {
                      acceptTerms = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text.rich(
                    TextSpan(
                      text: "He leído y acepto los ",
                      style: TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Términos y condiciones de uso",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                        ),
                        TextSpan(text: " y las "),
                        TextSpan(
                          text: "Políticas de privacidad.",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ✅ Checkbox 2
                CheckboxListTile(
                  value: acceptHealthPolicy,
                  activeColor: const Color(0xFF5B3256),
                  onChanged: (value) {
                    setState(() {
                      acceptHealthPolicy = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text.rich(
                    TextSpan(
                      text: "He leído y acepto la ",
                      style: TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Política de datos de salud de Lunaria.",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Botón continuar → Navegar a WarningScreen
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          canContinue ? const Color(0xFF5B3256) : Colors.grey,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: canContinue
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const WarningScreen()), // 👈 lleva a Warning
                            );
                          }
                        : null,
                    child: const Text(
                      "Continuar",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
