import 'package:flutter/material.dart';
import 'package:flutter_application_4/providers/todoitems_provider.dart';
import 'package:flutter_application_4/screens/add_page.dart';
import 'package:flutter_application_4/screens/update_page.dart';
import 'package:flutter_application_4/widgets/listtile.dart';
import 'package:provider/provider.dart';

class TodoitemsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Container(
        padding: EdgeInsets.all(60),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(Icons.playlist_add, color: Colors.white, size: 50),
                Text(
                  "To Day Do",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
            Consumer<TodoitemsProvider>(
              builder: ((context, value, child) {
                final total = value.item?.items.length ?? 0;
                return Text(
                  "$total Tasks",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                );
              }),
            ),
            Expanded(
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                ),
                child: Consumer<TodoitemsProvider>(
                  builder: (context, value, child) {
                    final tasks = value.item?.items;

                    if (tasks == null) {
                      value.getAll();
                      return Center(child: CircularProgressIndicator());
                    } else {
                      //iohoih
                      return ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return Listtile(
                            taskTitle: tasks[index].title,
                            onUpdate: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return UpdatePage(
                                    id: tasks[index].id,
                                    oldTitle: tasks[index].title,
                                  );
                                },
                              );
                            },
                            onDelete: () {
                              value.deleteItem(tasks[index].id);
                            },
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return AddPage();
            },
          );
        },
        backgroundColor: Colors.red[400],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
