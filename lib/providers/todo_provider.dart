import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

class TodoProvider with ChangeNotifier {
  final ApiService apiService = ApiService();
  List<Todo> todos = [];
  bool isLoading = false;

  Future<void> fetchToDos() async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await apiService.fetchToDos();
      todos = data.take(15).toList();
    } catch (e) {
      debugPrint("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  void addToDo(String title) {
    todos.add(
      Todo(userId: 1, id: todos.length + 1, title: title, completed: false),
    );
    notifyListeners();
  }

  void deleteToDo(int index) {
    todos.removeAt(index);
    notifyListeners();
  }
}
