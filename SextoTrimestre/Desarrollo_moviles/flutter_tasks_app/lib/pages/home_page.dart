import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String name = 'Nombre de Usuario';
  String email = 'correo@ejemplo.com';
  String bio = 'Aquí va una breve descripción del usuario.';
  String? imagePath;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? widget.username;
      email = prefs.getString('email') ?? email;
      bio = prefs.getString('bio') ?? bio;
      imagePath = prefs.getString('imagePath');
    });
  }

  Future<void> _saveProfile(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => imagePath = picked.path);
      _saveProfile('imagePath', picked.path);
    }
  }

  void _editField(String field, String currentValue, Function(String) onSave, String key) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Editar \$field'),
        content: TextField(controller: controller, decoration: InputDecoration(hintText: 'Ingrese su \$field')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              final newValue = controller.text.trim();
              onSave(newValue);
              _saveProfile(key, newValue);
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = imagePath != null && File(imagePath!).existsSync()
        ? FileImage(File(imagePath!))
        : const AssetImage('assets/avatar.png') as ImageProvider;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Pop to root (login)
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(radius: 60, backgroundImage: avatar),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).primaryColor,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.white),
                        onPressed: _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(name),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField('Nombre', name, (v) => setState(() => name = v), 'name'),
                ),
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.email),
                title: Text(email),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField('Correo', email, (v) => setState(() => email = v), 'email'),
                ),
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.info),
                title: Text(bio),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editField('Biografía', bio, (v) => setState(() => bio = v), 'bio'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}