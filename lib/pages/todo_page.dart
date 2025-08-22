import 'package:flutter/material.dart';
import 'package:flutter_application_2/providers/todo_provider.dart';
import 'package:flutter_application_2/widgets/add_todo_widget.dart';
import 'package:provider/provider.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<TodoProvider>(context, listen: false).fetchToDos(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text('Todo App')),
      body: Consumer<TodoProvider>(
        builder: (context, provider, _) {
          return provider.isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: provider.todos.length,
                itemBuilder: (context, index) {
                  final todo = provider.todos[index];

                  return Dismissible(
                    key: Key(todo.id.toString()),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (direction) {
                      todoProvider.deleteToDo(index);
                    },
                    child: ListTile(
                      leading:
                          todo.completed == true
                              ? Icon(Icons.check)
                              : Icon(Icons.circle_outlined),
                      title: Text(todo.title),
                    ),
                  );
                },
              );
        },
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () => addToDo(context),
        child: Text('Add Todo'),
      ),
    );
  }
}
