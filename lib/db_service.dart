import 'dart:async';
import 'db_helper.dart';

class DbService {
  DbService._private();
  static final DbService instance = DbService._private();

  final StreamController<List<Map<String, dynamic>>> _controller = StreamController.broadcast();
  Stream<List<Map<String, dynamic>>> get stream => _controller.stream;

  Future<void> init() async {
    await _emit();
  }

  Future<void> _emit() async {
    final list = await DbHelper.getAll(limit: 100, offset: 0);
    _controller.add(list);
  }

  Future<void> addTask(String title, String? desc) async {
    await DbHelper.insert({'title': title, 'description': desc ?? '', 'isCompleted': 0});
    await _emit();
  }

  Future<void> toggleTask(int id, int current) async {
    final next = current == 1 ? 0 : 1;
    await DbHelper.update(id, {'isCompleted': next});
    await _emit();
  }

  Future<void> deleteTask(int id) async {
    await DbHelper.delete(id);
    await _emit();
  }
}
