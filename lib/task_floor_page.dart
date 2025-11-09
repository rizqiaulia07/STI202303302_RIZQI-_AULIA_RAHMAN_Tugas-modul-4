import 'package:flutter/material.dart';
import 'db_service.dart';

class TaskFloorPage extends StatefulWidget {
  const TaskFloorPage({super.key});
  @override
  State<TaskFloorPage> createState() => _TaskFloorPageState();
}

class _TaskFloorPageState extends State<TaskFloorPage> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    DbService.instance.stream.listen((event) {
      setState(() {}); // rebuild when stream emits; we don't keep a local copy here
    });
  }

  Future<void> _add() async {
    if (_titleCtrl.text.trim().isEmpty) return;
    await DbService.instance.addTask(_titleCtrl.text.trim(), _descCtrl.text.trim());
    _titleCtrl.clear(); _descCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task (Floor-like Stream)')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Judul')),
            TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Deskripsi')),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _add, child: const Text('Tambah')),
          ]),
        ),
        const Divider(),
        Expanded(
          child: StreamBuilder<List<Map<String, dynamic>>>(
            stream: DbService.instance.stream,
            builder: (context, snapshot) {
              final list = snapshot.data ?? [];
              if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final t = list[i];
                  final done = (t['isCompleted'] as int) == 1;
                  return ListTile(
                    title: Text(t['title']),
                    subtitle: Text(t['description'] ?? ''),
                    leading: IconButton(icon: Icon(done ? Icons.check_box : Icons.check_box_outline_blank), onPressed: () => DbService.instance.toggleTask(t['id'] as int, t['isCompleted'] as int)),
                    trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => DbService.instance.deleteTask(t['id'] as int)),
                  );
                },
              );
            },
          ),
        )
      ]),
    );
  }
}
