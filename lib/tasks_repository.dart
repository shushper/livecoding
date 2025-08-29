class TasksRepository {

  static Future<List<dynamic>> getTasks() async {
    return [
      {"title": "Buy milk", "done": false},
      {"title": "Call mom", "done": true},
      {"title": "", "done": false},
    ];
  }
}