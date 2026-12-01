class ToDoItemsModel {
  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  final String createdAt;

  new({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });
}

class ToDoItems {
  final String message;
  final bool status;
  final List<ToDoItemsModel> items;

  ToDoItems({required this.items, required this.message, required this.status});

  factory ToDoItems.fromJson(Map<String, dynamic> json) {
    final itemList = json["todoList"]
        .map<ToDoItemsModel>(
          (item) => ToDoItemsModel(
            id: item["id"],
            title: item["title"] ?? "",
            description: item["description"] ?? "",
            isCompleted: item["isCompleted"] ?? false,
            createdAt: item["createdAt"] ?? "",
          ),
        )
        .toList();
    return ToDoItems(
      items: itemList,
      message: json["message"],
      status: json["status"],
    );
  }
}
