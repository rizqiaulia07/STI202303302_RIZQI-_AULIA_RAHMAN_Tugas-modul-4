import 'dart:async';

class TaskDto {
  int? id;
  String title;
  String? description;
  bool isCompleted;
  TaskDto({this.id, required this.title, this.description, this.isCompleted = false});

  factory TaskDto.fromMap(Map<String, dynamic> m) => TaskDto(id: m['id'] as int?, title: m['title'] as String, description: m['description'] as String?, isCompleted: (m['isCompleted'] as int) == 1);
  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'description': description, 'isCompleted': isCompleted ? 1 : 0};
}

class MockApiService {
  MockApiService._private();
  static final MockApiService instance = MockApiService._private();

  final List<TaskDto> _store = [];
  int _auto = 1;

  Future<List<TaskDto>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_store);
  }

  Future<TaskDto> createTask(TaskDto t) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final nt = TaskDto(id: _auto++, title: t.title, description: t.description, isCompleted: t.isCompleted);
    _store.add(nt);
    return nt;
  }

  Future<void> deleteTask(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _store.removeWhere((e) => e.id == id);
  }

  Future<TaskDto?> updateTask(int id, TaskDto t) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final idx = _store.indexWhere((e) => e.id == id);
    if (idx == -1) return null;
    _store[idx].title = t.title;
    _store[idx].description = t.description;
    _store[idx].isCompleted = t.isCompleted;
    return _store[idx];
  }
}
