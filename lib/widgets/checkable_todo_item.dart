import 'package:flutter/material.dart';
import 'package:to_do_application/model/to_do_model.dart';


class CheckableTodoItem extends StatelessWidget {
  const CheckableTodoItem({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  final TodoModel todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  Color get priorityColor {
    switch (todo.priority) {
      case Priority.urgent:
        return Colors.red;
      case Priority.low:
        return Colors.green;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(todo.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          leading: Checkbox(
            value: todo.isDone,
            onChanged: (_) => onToggle(),
            activeColor: priorityColor,
          ),
          title: Text(
            todo.text,
            style: TextStyle(
              fontSize: 16,
              decoration:
                  todo.isDone ? TextDecoration.lineThrough : null,
            ),
          ),
          trailing: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: priorityColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              todo.priority.name.toUpperCase(),
              style: TextStyle(
                color: priorityColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../model/to_do_model.dart';

// class CheckableTodoItem extends StatelessWidget {
//   const CheckableTodoItem({
//     super.key,
//     required this.todo,
//     required this.onToggle,
//     required this.onDelete,
//   });

//   final TodoModel todo;
//   final VoidCallback onToggle;
//   final VoidCallback onDelete;

//   @override
//   Widget build(BuildContext context) {
//     IconData icon = Icons.low_priority;

//     if (todo.priority == Priority.urgent) {
//       icon = Icons.notifications_active;
//     } else if (todo.priority == Priority.normal) {
//       icon = Icons.list;
//     }

//     return Dismissible(
//       key: ValueKey(todo.id),
//       direction: DismissDirection.endToStart,
//       background: Container(
//         color: Colors.red,
//         alignment: Alignment.centerRight,
//         padding: const EdgeInsets.only(right: 20),
//         child: const Icon(Icons.delete, color: Colors.white),
//       ),
//       onDismissed: (_) => onDelete(),
//       child: ListTile(
//         leading: Checkbox(
//           value: todo.isDone,
//           onChanged: (_) => onToggle(),
//         ),
//         title: Text(
//           todo.text,
//           style: TextStyle(
//             decoration:
//                 todo.isDone ? TextDecoration.lineThrough : null,
//           ),
//         ),
//         trailing: Icon(icon),
//       ),
//     );
//   }
// }
