import 'package:flutter/material.dart';
import 'home_page.dart';
import 'tasks_page.dart';

class DashboardPage extends StatefulWidget {
  final String username;
  final Map<String, String> users;
  const DashboardPage({super.key, required this.username, required this.users});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(username: widget.username),
      const TasksPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    // close drawer if open
    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi App Flutter')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.username),
              accountEmail: const Text('correo@ejemplo.com'),
              currentAccountPicture: const CircleAvatar(child: Icon(Icons.person, size: 36)),
            ),
            ListTile(leading: const Icon(Icons.person), title: const Text('Perfil'), onTap: () => _onItemTapped(0)),
            ListTile(leading: const Icon(Icons.list), title: const Text('Tareas'), onTap: () => _onItemTapped(1)),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Cerrar sesión'),
              onTap: () {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LogoutPlaceholder()), (route) => false);
              },
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tareas'),
        ],
      ),
    );
  }
}

// A tiny placeholder that immediately returns to login (simulating logout)
class LogoutPlaceholder extends StatelessWidget {
  const LogoutPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    Future.microtask(() {
      Navigator.popUntil(context, (r) => r.isFirst);
    });
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}