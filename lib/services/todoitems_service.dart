import 'package:dio/dio.dart';
import 'package:flutter_application_4/models/todoitems.dart';

class ToDoItemsService {
  static Dio dio = Dio();

  static Future<ToDoItems> getData() async {
    try {
      Response response = await dio.get(
        "https://mytodoapi.runasp.net/api/Todoitems",
      );

      return ToDoItems.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> add({required String title}) async {
    try {
      await dio.post(
        "https://mytodoapi.runasp.net/api/Todoitems",
        data: {"title": title},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> delete({required int id}) async {
    try {
      await dio.delete("https://mytodoapi.runasp.net/api/Todoitems/$id");
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> update({required int id, required String title}) async {
    try {
      await dio.put(
        "https://mytodoapi.runasp.net/api/Todoitems/$id",
        data: {"title": title},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
