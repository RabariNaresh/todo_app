class TodoModel{
  int? id,userId;
  String? todo;
  bool? completed;

  TodoModel({
    this.id,
    this.userId,
    this.completed,
    this.todo
  });

  factory TodoModel.fromjson(Map m1){
    return TodoModel(
        id: m1['id'] ?? "0" ,
        userId: m1["userId"] ?? "no user id",
        completed: m1["completed"] ?? "no data ",
        todo: m1["todo"] ?? "no todo"
    );
  }

}