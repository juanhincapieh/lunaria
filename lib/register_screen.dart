import 'package:flutter/material.dart';
import 'agreement_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _birthDateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6EDDF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // 🔹 Título
                const Text(
                  "¡Bienvenida/o a Lunaria!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Color(0xFFE48C8C),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "¿Ya tienes una cuenta? Ingresa aquí.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Campo: Nombre
                _buildTextField("Nombre", _nameController),

                const SizedBox(height: 16),

                // 🔹 Campo: Correo
                _buildTextField("Correo", _emailController,
                    keyboardType: TextInputType.emailAddress),

                const SizedBox(height: 16),

                // 🔹 Campo: Contraseña
                _buildTextField("Contraseña", _passwordController,
                    obscureText: true),

                const SizedBox(height: 16),

                // 🔹 Campo: Fecha de nacimiento
                GestureDetector(
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode()); // cierra teclado
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                      locale: const Locale("es", "ES"),
                    );
                    if (picked != null) {
                      setState(() {
                        _birthDateController.text =
                            "${picked.day}/${picked.month}/${picked.year}";
                      });
                    }
                  },
                  child: AbsorbPointer(
                    child: _buildTextField(
                      "Fecha de nacimiento",
                      _birthDateController,
                      hintText: "DD/MM/AAAA",
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Botón Crear
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B3256),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AgreementScreen()),
                        );
                      }
                    },
                    child: const Text(
                      "Crear",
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

  // 🔹 Función auxiliar para campos de texto
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF5B3256),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: const Color(0xFFD8C1BD),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Por favor ingresa $label";
            }
            return null;
          },
        ),
      ],
    );
  }
}
