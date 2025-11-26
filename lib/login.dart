import 'package:flutter/material.dart';
import 'package:flutter_application_1/registro.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pantalla de Login
/// Permite a usuarios registrados iniciar sesión
/// Si no tienen cuenta, pueden ir al registro
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controladores para capturar datos del formulario
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Clave global para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // Variable para controlar si la contraseña es visible
  bool _obscurePassword = true;

  /// Función para validar el login
  /// Verifica si el email existe en SharedPreferences (datos registrados)
  /// y si la contraseña coincide
  Future<void> _validarLogin() async {
    // Validar que el formulario sea correcto
    if (_formKey.currentState!.validate()) {
      String email = emailController.text.trim();
      String password = passwordController.text.trim();

      // Obtener datos guardados en SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String? savedEmail = prefs.getString('userEmail');
      String? savedPassword = prefs.getString('userPassword');

      // Verificar si el email existe en los datos guardados
      if (savedEmail == email) {
        // Email encontrado - verificar contraseña
        if (savedPassword == password) {
          // LOGIN EXITOSO ✅
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("¡Bienvenido! Login exitoso"),
              backgroundColor: Colors.green,
            ),
          );
          // Aquí iría la navegación a la pantalla principal
          // Navigator.of(context).pushReplacementNamed('/home');
        } else {
          // Contraseña incorrecta ❌
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Contraseña incorrecta"),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        // El email NO está registrado - REDIRIGIR A REGISTRO
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Usuario no encontrado. Ve a registro"),
            backgroundColor: Colors.orange,
          ),
        );

        // Navegar a la pantalla de registro después de 2 segundos
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const RegisterPage()));
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar con título y color naranja
      appBar: AppBar(
        title: const Text("Iniciar Sesión"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // Formulario con validación
        child: Form(
          key: _formKey,

          // ListView para permitir scroll en pantallas pequeñas
          child: ListView(
            children: [
              // Título de la sección
              const Text(
                "Login",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              // Subtítulo
              const Text(
                "Ingresa tus credenciales para acceder",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 32),

              // CAMPO DE EMAIL
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Correo electrónico",
                  hintText: "ejemplo@email.com",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,

                // Validación del email
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Por favor ingresa tu email";
                  }
                  if (!value.contains("@")) {
                    return "Email inválido";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // CAMPO DE CONTRASEÑA
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  hintText: "Ingresa tu contraseña",
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),

                  // Botón para mostrar/ocultar contraseña
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),

                // Ocultar la contraseña
                obscureText: _obscurePassword,

                // Validación de contraseña
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Por favor ingresa tu contraseña";
                  }
                  if (value.length < 6) {
                    return "La contraseña debe tener al menos 6 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // BOTÓN DE LOGIN
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),

                onPressed: _validarLogin,

                child: const Text(
                  "Iniciar Sesión",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 16),

              // SECCIÓN DE REGISTRO
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("¿No tienes cuenta? "),

                  // Botón para ir a registro
                  GestureDetector(
                    onTap: () {
                      // Navegar a la pantalla de registro
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },

                    child: const Text(
                      "Regístrate aquí",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // INFORMACIÓN ÚTIL (Usuarios de prueba)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Usuarios de prueba:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Email: usuario@email.com\nContraseña: password123",
                      style: TextStyle(fontSize: 11),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Email: admin@email.com\nContraseña: admin123",
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Limpiar controladores al salir de la pantalla
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
