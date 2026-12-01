import 'package:flutter/material.dart';
import 'package:flutter_application_4/providers/todoitems_provider.dart';
import 'package:provider/provider.dart';

class UpdatePage extends StatelessWidget {
  final int id;
  final String oldTitle;

  const new({super.key, required this.id, required this.oldTitle});

  @override
  Widget build(BuildContext context) {
    String newTitle = oldTitle;

    final provider = Provider.of<TodoitemsProvider>(context, listen: false);
    return Container(
      child: Column(
        mainAxisSize: .min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Update Task",
              textAlign: .center,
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
              controller: TextEditingController(text: oldTitle),
              onChanged: (value) => newTitle = value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextButton(
              onPressed: () {
                if (newTitle.trim().isNotEmpty) {
                  provider.updateItem(id, newTitle);
                  Navigator.pop(context);
                }
              },
              style: TextButton.styleFrom(backgroundColor: Colors.teal),
              child: Text("Update", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
