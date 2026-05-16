import 'package:flutter/material.dart';
import 'package:taskmanager/model/task_model.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),

      child: ListTile(
        title: Text(task.title),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(task.description),
            Text(task.date),
            Text(task.status),
            Text(task.category),
          ],
        ),
      ),
    );
  }
}
