import 'package:flutter/material.dart';

class Listtile extends StatelessWidget {
  final String taskTitle;
  final VoidCallback onUpdate;
  final VoidCallback onDelete;

  const new({super.key, required this.taskTitle, required this.onUpdate, required this.onDelete});

  

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: ListTile(
        title: Text(taskTitle),
        trailing: Row(
            mainAxisSize: .min,
            children: [
              IconButton(onPressed: onUpdate, icon: Icon(Icons.edit, color: Colors.blue,)),
              IconButton(onPressed: onDelete, icon: Icon(Icons.remove, color: Colors.red,))
            ],
        ),
      )
    );
  }
}