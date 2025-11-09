import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

class FileDemoPage extends StatefulWidget {
  const FileDemoPage({super.key});
  @override
  State<FileDemoPage> createState() => _FileDemoPageState();
}

class _FileDemoPageState extends State<FileDemoPage> {
  int _counter = 0;
  String _profileJson = '';

  Future<File> get _counterFile async => File('\${(await _docDir).path}/counter.txt');
  Future<File> get _profileFile async => File('\${(await _docDir).path}/profile.json');

  Future<void> _readCounter() async {
    try {
      final file = await _counterFile;
      final content = await file.readAsString();
      setState(() => _counter = int.tryParse(content) ?? 0);
    } catch (_) {
      setState(() => _counter = 0);
    }
  }

  Future<void> _writeCounter(int v) async {
    final f = await _counterFile;
    await f.writeAsString('\$v');
  }

  Future<void> _saveProfile(Map<String, dynamic> p) async {
    final f = await _profileFile;
    await f.writeAsString(jsonEncode(p));
    await _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final f = await _profileFile;
      final s = await f.readAsString();
      setState(() => _profileJson = s);
    } catch (_) {
      setState(() => _profileJson = '');
    }
  }

  Future<void> _deleteProfile() async {
    try {
      final f = await _profileFile;
      if (await f.exists()) await f.delete();
      await _loadProfile();
    } catch (_) {}
  }

  @override
  void initState() {
    super.initState();
    _readCounter();
    _loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('File Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Counter: $_counter', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            ElevatedButton(
                onPressed: () async {
                  setState(() => _counter += 1);
                  await _writeCounter(_counter);
                },
                child: const Text('Tambah')),
            const Divider(),
            ElevatedButton(
                onPressed: () async {
                  final sample = {'name': 'Rizqi', 'email': 'you@example.com', 'age': 21};
                  await _saveProfile(sample);
                },
                child: const Text('Simpan profile.json (sample)')),
            const SizedBox(height: 8),
            Row(children: [
              ElevatedButton(onPressed: _loadProfile, child: const Text('Tampilkan')),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: _deleteProfile, child: const Text('Hapus')),
            ]),
            const SizedBox(height: 12),
            Expanded(child: SingleChildScrollView(child: Text(_profileJson.isEmpty ? '(kosong)' : _profileJson))),
          ],
        ),
      ),
    );
  }
}
