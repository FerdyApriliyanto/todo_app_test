import 'package:flutter/material.dart';
import 'package:flutter_application_2/providers/todo_provider.dart';
import 'package:provider/provider.dart';

void addToDo(BuildContext context) {
  final TextEditingController toDoController = TextEditingController();
  final todoProvider = Provider.of<TodoProvider>(context, listen: false);

  showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text('Add To Do Here'),
          content: TextField(controller: toDoController),
          actions: [
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    todoProvider.addToDo(toDoController.text);
                    Navigator.pop(context);
                  },
                  child: Text('Submit'),
                ),
                SizedBox(width: 12,),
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
