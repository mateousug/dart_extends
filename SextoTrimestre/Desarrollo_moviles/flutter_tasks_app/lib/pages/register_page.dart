import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final Map<String, String> users;
  const RegisterPage({super.key, required this.users});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _newUserController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();
  String _message = '';

  void _register() {
    final user = _newUserController.text.trim();
    final pass = _newPassController.text.trim();
    if (user.isEmpty || pass.isEmpty) {
      setState(() => _message = 'Los campos no pueden estar vacíos');
      return;
    }
    if (widget.users.containsKey(user)) {
      setState(() => _message = 'El usuario ya existe');
    } else {
      widget.users[user] = pass;
      setState(() => _message = 'Usuario registrado con éxito');
      Future.delayed(const Duration(seconds: 1), () => Navigator.pop(context));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(controller: _newUserController, decoration: const InputDecoration(labelText: 'Nuevo usuario', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(controller: _newPassController, obscureText: true, decoration: const InputDecoration(labelText: 'Nueva contraseña', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _register, child: const Text('Registrar'))),
                  const SizedBox(height: 8),
                  Text(_message, style: const TextStyle(color: Colors.green)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}