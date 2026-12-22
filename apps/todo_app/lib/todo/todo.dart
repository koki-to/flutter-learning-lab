class Todo {
  final String title;
  final bool isDone;
  Todo(
    this.title,
    this.isDone,
  );

  factory Todo.empty() => Todo('', false);
}
