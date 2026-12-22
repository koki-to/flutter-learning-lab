import 'package:flutter/material.dart';
import 'package:todo_app/todo/todo.dart';
import 'package:todo_app/todo/todo_edit_page.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});
  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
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
                ? const Expanded(
                    child: Center(
                      child: Text('Todoがありません'),
                    ),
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
                          title: InkWell(
                            child: Text(todo.title),
                            onTap: () async {
                              final result = await Navigator.push<Todo>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TodoEditPage(
                                    todo: todo,
                                  ),
                                ),
                              );
                              if (result != null) {
                                setState(() {
                                  todoList[index] = Todo(
                                    result.title,
                                    result.isDone,
                                  );
                                });
                              }
                            },
                          ),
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
