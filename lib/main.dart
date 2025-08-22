import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map> todos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchToDos();
  }

  Future<void> fetchToDos() async {
    final dio = Dio();
    dio.options.headers = {
      "Accept": "application/json",
      "Content-Type": "application/json",
    };

    print('fetching...');

    try {
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/todos',
      );

      final data = response.data;

      print('${response.statusCode}');

      if (response.statusCode == 200) {
        if (data is List) {
          setState(() {
            todos = data.map((e) => e as Map<String, dynamic>).toList();
            isLoading = false;
          });
        }

        print('success');
      } else {
        setState(() {});
        isLoading = false;
        throw Exception('Failed');
      }
    } catch (e) {
      print('$e');

      print('failed');
    }
  }

  void addToDo() {
    final TextEditingController toDoController = TextEditingController();

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Add To Do Here'),
            content: TextField(controller: toDoController),
            actions: [
              Row(
                children: [
                  ElevatedButton(onPressed: () {}, child: Text('Submit')),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo App')),
      body:
          isLoading
              ? CircularProgressIndicator()
              : ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index] as Map<String, dynamic>;

                  return ListTile(
                    leading:
                        todo['completed'] == true
                            ? Icon(Icons.check)
                            : Icon(Icons.circle_outlined),
                    title: Text(todo['title'].toString()),
                  );
                },
              ),
      floatingActionButton: ElevatedButton(
        onPressed: () => addToDo(),
        child: Text('Add Todo'),
      ),
    );
  }
}
