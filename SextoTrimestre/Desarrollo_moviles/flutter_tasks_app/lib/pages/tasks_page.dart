import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';
import 'task_detail_page.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});
  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = [];
  String filter = 'Todas';

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tasks');
    if (data != null) {
      setState(() => tasks = Task.decode(data));
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('tasks', Task.encode(tasks));
  }

  void _addTask(Task t) {
    setState(() => tasks.add(t));
    _saveTasks();
  }

  void _removeTask(int index) {
    setState(() => tasks.removeAt(index));
    _saveTasks();
  }

  void _toggleCompleted(int index, bool? value) {
    setState(() => tasks[index].completed = value ?? false);
    _saveTasks();
  }

  void _showAddTaskDialog() {
    final titleController = TextEditingController();
    String priority = 'Media';
    String deadline = DateTime.now().toIso8601String().split('T')[0];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Nueva tarea'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Título')),
                const SizedBox(height: 10),
                Row(children: [
                  const Text('Fecha límite: '),
                  Text(deadline),
                  IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) setDialogState(() => deadline = picked.toIso8601String().split('T')[0]);
                    },
                  ),
                ]),
                DropdownButton<String>(
                  value: priority,
                  items: ['Alta', 'Media', 'Baja'].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                  onChanged: (v) => setDialogState(() => priority = v ?? 'Media'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  _addTask(Task(title: titleController.text.trim(), deadline: deadline, priority: priority));
                  Navigator.pop(context);
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  List<Task> get _filtered {
    if (filter == 'Todas') return tasks;
    if (filter == 'Pendientes') return tasks.where((t) => !t.completed).toList();
    if (filter == 'Completadas') return tasks.where((t) => t.completed).toList();
    return tasks.where((t) => t.priority == filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Tareas'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) => setState(() => filter = v),
            itemBuilder: (_) => <PopupMenuEntry<String>>[
              const PopupMenuItem(value: 'Todas', child: Text('Todas')),
              const PopupMenuItem(value: 'Pendientes', child: Text('Pendientes')),
              const PopupMenuItem(value: 'Completadas', child: Text('Completadas')),
              const PopupMenuItem(value: 'Alta', child: Text('Alta prioridad')),
              const PopupMenuItem(value: 'Media', child: Text('Media prioridad')),
              const PopupMenuItem(value: 'Baja', child: Text('Baja prioridad')),
            ],
            icon: const Icon(Icons.filter_list),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _filtered.length,
        itemBuilder: (context, index) {
          final task = _filtered[index];
          return Dismissible(
            key: Key(task.title + index.toString()),
            onDismissed: (_) {
              final realIndex = tasks.indexOf(task);
              _removeTask(realIndex);
            },
            background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
            child: Card(
              child: ListTile(
                leading: Checkbox(value: task.completed, onChanged: (v) => _toggleCompleted(tasks.indexOf(task), v)),
                title: Text(task.title, style: TextStyle(decoration: task.completed ? TextDecoration.lineThrough : TextDecoration.none)),
                subtitle: Text('Fecha: \${task.deadline} • Prioridad: \${task.priority}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailPage(task: task))),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: _showAddTaskDialog, child: const Icon(Icons.add)),
    );
  }
}