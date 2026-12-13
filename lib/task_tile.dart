import 'package:flutter/material.dart';
import '../task.dart';

class TaskTile extends StatelessWidget {

  final Task task;
  final VoidCallback onSupprimer;
  final ValueChanged<bool?> onChanged;

  const TaskTile({
    super.key,
    required this.task,
    required this.onSupprimer,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: Checkbox(
        value: task.estTerminee,
        onChanged: onChanged,
      ),

      title: Text(
        task.titre,
        style: TextStyle(
          decoration: task.estTerminee
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),

      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: onSupprimer,
      ),

    );
  }
}