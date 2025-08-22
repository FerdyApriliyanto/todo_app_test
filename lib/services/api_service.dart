import 'package:dio/dio.dart';
import '../models/todo.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<Todo>> fetchToDos() async {
    dio.options.headers = {
      "Accept": "application/json",
      "Content-Type": "application/json",
    };

    try {
      print('fetching...');

      final response = await dio.get(
        "https://jsonplaceholder.typicode.com/todos",
      );

      print('${response.statusCode}');

      if (response.statusCode == 200) {
        final data = response.data as List;
        print('success');
        return data.map((e) => Todo.fromJson(e)).toList();
      } else {
        print('failed');
        throw Exception("Failed: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
