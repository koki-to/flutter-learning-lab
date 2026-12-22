import 'package:flutter/material.dart';
import 'package:todo_app/todo/todo.dart';

class TodoEditPage extends StatefulWidget {
  const TodoEditPage({super.key, required this.todo});
  final Todo todo;
  @override
  State<TodoEditPage> createState() => _TodoEditPageState();
}

class _TodoEditPageState extends State<TodoEditPage> {
  late TextEditingController titleTextController;
  @override
  void initState() {
    super.initState();
    titleTextController = TextEditingController(text: widget.todo.title);
  }

  @override
  void dispose() {
    titleTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Todo List'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: titleTextController,
              ),
              const SizedBox(height: 80),
              TextButton(
                onPressed: () {
                  if (titleTextController.text.trim().isEmpty) {
                    return;
                  }
                  Navigator.pop(
                    context,
                    Todo(
                      titleTextController.text.trim(),
                      widget.todo.isDone,
                    ),
                  );
                },
                style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blueAccent)),
                child: const Text(
                  '更新',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.redAccent)),
                child: const Text(
                  'キャンセル',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
