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
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Todo> todoList = [];
  final titleTextController = TextEditingController();

  @override
  void dispose() {
    titleTextController.dispose();
    super.dispose();
  }

  void changeTitle(String text) {
    setState(() {
      titleTextController.text = text;
    });
  }

  void changeTodoIsDone(int index, bool isDone) {
    final todo = todoList[index];
    setState(() {
      todoList[index] = Todo(
        todo.title,
        isDone,
      );
    });
  }

  void addTodo() {
    if (titleTextController.text.trim().isEmpty) return;
    final todo = Todo(titleTextController.text.trim(), false);
    setState(() {
      todoList = [...todoList, todo];
    });
    titleTextController.clear();
  }

  void deleteTodo(int index) {
    setState(() {
      todoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Todo List'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: titleTextController,
                    onChanged: (value) => changeTitle(value),
                  ),
                ),
              ),
              SizedBox(
                width: 40.0,
                height: 40.0,
                child: FilledButton(
                  style:
                      FilledButton.styleFrom(padding: const EdgeInsets.all(8)),
                  onPressed: addTodo,
                  child: const Icon(Icons.add),
                ),
              )
            ]),
            const Divider(),
            todoList.isEmpty
                ? const Center(
                    child: Text('Todoがありません'),
                  )
                : Expanded(
                    child: ListView.builder(
                      itemCount: todoList.length,
                      itemBuilder: (context, index) {
                        final todo = todoList[index];
                        return ListTile(
                          leading: InkWell(
                            onTap: () => changeTodoIsDone(index, !todo.isDone),
                            child: Icon(
                              todo.isDone
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                            ),
                          ),
                          title: Text(todo.title),
                          trailing: SizedBox(
                            width: 40.0,
                            height: 40.0,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.all(8)),
                              onPressed: () => deleteTodo(index),
                              child: const Icon(Icons.clear),
                            ),
                          ),
                        );
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }
}

class Todo {
  final String title;
  final bool isDone;
  Todo(
    this.title,
    this.isDone,
  );

  factory Todo.empty() => Todo('', false);
}
