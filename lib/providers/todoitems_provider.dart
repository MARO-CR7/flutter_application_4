import 'package:flutter/foundation.dart';
import 'package:flutter_application_4/models/todoitems.dart';
import 'package:flutter_application_4/services/todoitems_service.dart';

class TodoitemsProvider extends ChangeNotifier {
  ToDoItems? item;

  Future<void> getAll() async {
    item = await ToDoItemsService.getData();
    notifyListeners();
  }

  Future<void> addItem(String title) async {
    await ToDoItemsService.add(title: title);
    await getAll();
    notifyListeners();
  }

  Future<void> deleteItem(int id) async {
    await ToDoItemsService.delete(id: id);
    await getAll();
    notifyListeners();
  }

  Future<void> updateItem(int id, String title) async {
    await ToDoItemsService.update(id: id, title: title);
    await getAll();
    notifyListeners();
  }
}
