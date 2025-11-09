import 'package:flutter/material.dart';
import 'mock_api_service.dart';

class TaskApiPage extends StatefulWidget {
  const TaskApiPage({super.key});
  @override
  State<TaskApiPage> createState() => _TaskApiPageState();
}

class _TaskApiPageState extends State<TaskApiPage> {
  final api = MockApiService.instance;
  List<TaskDto> _tasks = [];
  final _titleCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await api.getTasks();
      setState(() => _tasks = list);
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal ambil data: \$e')));
    }
  }

  Future<void> _create() async {
    try {
      await api.createTask(TaskDto(title: _titleCtrl.text));
      _titleCtrl.clear();
      await _load();
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal membuat: \$e')));
    }
  }

  Future<void> _delete(int id) async {
    try {
      await api.deleteTask(id);
      await _load();
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal hapus: \$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task (Mock API)')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Judul baru')),
          ElevatedButton(onPressed: _create, child: const Text('Buat (mock)')),
          const Divider(),
          Expanded(child: ListView.builder(
            itemCount: _tasks.length,
            itemBuilder: (_, i) {
              final t = _tasks[i];
              return ListTile(title: Text(t.title), subtitle: Text(t.description ?? ''), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => _delete(t.id ?? 0)));
            },
          ))
        ]),
      ),
    );
  }
}
