import 'package:flutter/material.dart';
import 'package:flutter_application_4/providers/todoitems_provider.dart';
import 'package:provider/provider.dart';

class AddPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String newTaskTitle = "";
    String newTaskDescreption = "";

    final provider = Provider.of<TodoitemsProvider>(context, listen: false);
    return Container(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Add Task",
              style: TextStyle(
                fontWeight: .bold,
                color: Colors.teal,
                fontSize: 30,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              textAlign: .center,
              onChanged: (value) {
                newTaskTitle = value;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15)))
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton(
              onPressed: () {
                if (newTaskTitle != "") {
                  provider.addItem(newTaskTitle);
                  Navigator.pop(context);
                }
              },
              style: TextButton.styleFrom(backgroundColor: Colors.teal),
              child: Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
