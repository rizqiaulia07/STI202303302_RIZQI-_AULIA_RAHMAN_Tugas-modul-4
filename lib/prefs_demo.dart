import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsDemoPage extends StatefulWidget {
  const PrefsDemoPage({super.key});
  @override
  State<PrefsDemoPage> createState() => _PrefsDemoPageState();
}

class _PrefsDemoPageState extends State<PrefsDemoPage> {
  final TextEditingController _controller = TextEditingController();
  String _storedText = '';
  bool _darkMode = false;
  String _language = 'id';
  bool _notifications = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _storedText = prefs.getString('greeting') ?? '';
      _darkMode = prefs.getBool('darkMode') ?? false;
      _language = prefs.getString('language') ?? 'id';
      _notifications = prefs.getBool('notifications') ?? true;
    });
  }

  Future<void> _saveText() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('greeting', _controller.text);
    _controller.clear();
    _loadPrefs();
  }

  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
    setState(() => _darkMode = value);
  }

  Future<void> _setLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', code);
    setState(() => _language = code);
  }

  Future<void> _toggleNotifications(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications', v);
    setState(() => _notifications = v);
  }

  Future<void> _exportPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final map = <String, dynamic>{
      'greeting': prefs.getString('greeting') ?? '',
      'darkMode': prefs.getBool('darkMode') ?? false,
      'language': prefs.getString('language') ?? 'id',
      'notifications': prefs.getBool('notifications') ?? true,
    };
    final json = jsonEncode(map);
    await showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (_) => AlertDialog(
              title: const Text('Export JSON'),
              content: SingleChildScrollView(child: Text(json)),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      brightness: _darkMode ? Brightness.dark : Brightness.light,
      useMaterial3: true,
    );
    return Theme(
      data: theme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Prefs Demo')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              SwitchListTile(title: const Text('Mode Gelap'), value: _darkMode, onChanged: _toggleDarkMode),
              DropdownButtonFormField<String>(
                initialValue: _language,
                decoration: const InputDecoration(labelText: 'Bahasa'),
                items: const [
                  DropdownMenuItem(value: 'id', child: Text('Indonesia')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                ],
                onChanged: (v) => _setLanguage(v ?? 'id'),
              ),
              SwitchListTile(title: const Text('Notifikasi'), value: _notifications, onChanged: _toggleNotifications),
              const SizedBox(height: 12),
              TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Tulis salam', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              Row(children: [
                ElevatedButton(onPressed: _saveText, child: const Text('Simpan')),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _exportPrefs, child: const Text('Ekspor JSON')),
              ]),
              const SizedBox(height: 12),
              Text('Tersimpan: ${_storedText.isEmpty ? '(kosong)' : _storedText}'),
            ],
          ),
        ),
      ),
    );
  }
}
