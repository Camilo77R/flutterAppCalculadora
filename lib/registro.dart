import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nombresController = TextEditingController();
  final TextEditingController apellidosController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController celularController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmarController = TextEditingController();

  /// Función para guardar los datos del usuario en SharedPreferences
  /// Recibe email y contraseña como parámetros
  /// Estos datos se guardan localmente en el dispositivo
  Future<void> _saveUserData(String email, String password) async {
    // Obtener instancia de SharedPreferences (almacenamiento local)
    final prefs = await SharedPreferences.getInstance();

    // Guardar el email en el almacenamiento local
    // 'userEmail' es la clave donde se guarda el dato
    await prefs.setString('userEmail', email);

    // Guardar la contraseña en el almacenamiento local
    // 'userPassword' es la clave donde se guarda el dato
    await prefs.setString('userPassword', password);

    // Mostrar mensaje de éxito (ScaffoldMessenger)
    // Este mensaje aparece en la parte inferior de la pantalla
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Registro exitoso! Los datos fueron guardados'),
        backgroundColor: Colors.green,
      ),
    );
  }

  /// Función que se ejecuta cuando presionas el botón "Registrar"
  /// Valida el formulario y guarda los datos si es correcto
  void _onRegistreButton() {
    // Validar que TODOS los campos del formulario sean correctos
    // _formKey.currentState!.validate() ejecuta todos los validators
    if (_formKey.currentState!.validate()) {
      // Si la validación es EXITOSA → llama a _saveUserData()
      // para guardar email y contraseña en SharedPreferences
      _saveUserData(
        emailController.text.trim(), // Email sin espacios en blanco
        passwordController.text.trim(), // Contraseña sin espacios
      );
    } else {
      // Si la validación FALLA → muestra mensaje de error rojo
      // Esto sucede cuando algún campo está vacío o no cumple requisitos
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos correctamente'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de Usuario"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [
              const Text(
                "Crear cuenta",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // Nombres
              TextFormField(
                controller: nombresController,
                decoration: const InputDecoration(
                  labelText: "Nombres",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Apellidos
              TextFormField(
                controller: apellidosController,
                decoration: const InputDecoration(
                  labelText: "Apellidos",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Correo electrónico",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains("@")) {
                    return "Correo inválido";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Celular
              TextFormField(
                controller: celularController,
                decoration: const InputDecoration(
                  labelText: "Número de celular",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  if (value.length < 10) {
                    return "Debe tener al menos 10 dígitos";
                  }
                  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "Solo se permiten números";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Contraseña
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: "Contraseña",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return "Mínimo 6 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Confirmar contraseña
              TextFormField(
                controller: confirmarController,
                decoration: const InputDecoration(
                  labelText: "Confirmar contraseña",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value != passwordController.text) {
                    return "Las contraseñas no coinciden";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // BOTÓN DE REGISTRAR
              // Al presionar ejecuta _onRegistreButton()
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),

                onPressed: _onRegistreButton,

                child: const Text("Registrar", style: TextStyle(fontSize: 18)),
              ),

              const SizedBox(height: 16),

              // SECCIÓN PARA IR AL LOGIN
              // Si ya tienes cuenta, puedes ir directamente al login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("¿Ya tienes cuenta? "),

                  // Botón para navegar al login
                  GestureDetector(
                    onTap: () {
                      // Navegar a la pantalla de login
                      // pop() vuelve a la pantalla anterior (login)
                      Navigator.of(context).pop();
                    },

                    child: const Text(
                      "Inicia sesión aquí",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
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
