import 'package:flutter/material.dart';
import 'register_page.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  final Map<String, String> _users = {
    'usuario1': '1234',
    'admin': 'admin123',
  };

  String _message = '';

  void _login() {
    final user = _userController.text.trim();
    final pass = _passController.text.trim();
    if (_users.containsKey(user) && _users[user] == pass) {
      setState(() => _message = 'Bienvenido, $user');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardPage(username: user, users: _users)),
      );
    } else {
      setState(() => _message = 'Usuario o contraseña incorrectos');
    }
  }

  void _goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RegisterPage(users: _users)),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const FlutterLogo(size: 72),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _userController,
                    decoration: const InputDecoration(labelText: 'Usuario', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Contraseña', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      child: const Text('Ingresar'),
                    ),
                  ),
                  TextButton(onPressed: _goToRegister, child: const Text('Crear cuenta')),
                  const SizedBox(height: 8),
                  Text(_message, style: const TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}