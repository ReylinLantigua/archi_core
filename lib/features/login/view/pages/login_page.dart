import 'package:archi_core/core/routes/app_routes.dart';
import 'package:archi_core/features/login/domain/repositories/login_repository_impl.dart';
import 'package:archi_core/features/login/view/widgets/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginPage> {
  void _validarCredenciales(
    BuildContext context,
    String email,
    String password,
  ) async {
    final repo = LoginRepositoryImpl();
    final user = await repo.login(email, password);

    if (user != null) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Credenciales inválidas")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.asset(
                  "../../../../../assets/images/log_ejemplo.png",
                  width: 100,
                  height: 100,
                ),

                const SizedBox(height: 24),
                const Text(
                  "Bienvenido",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Inicia sesión para continuar',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                LoginForm(
                  onSubmit: (email, password) =>
                      _validarCredenciales(context, email, password),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
