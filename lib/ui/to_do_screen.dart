
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_application/controller/to_do_controller.dart';
import 'package:to_do_application/model/to_do_model.dart';

import '../widgets/checkable_todo_item.dart';

class TodoScreen extends StatelessWidget {
  TodoScreen({super.key});

  final controller = Get.put(TodoController());

  void _showAddDialog(BuildContext context) {
    String text = '';
    Priority priority = Priority.normal;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Add New Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Task',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => text = value,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Priority>(
              value: priority,
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
              items: Priority.values.map((p) {
                return DropdownMenuItem(
                  value: p,
                  child: Text(p.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) priority = value;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (text.trim().isEmpty) return;
              controller.addTodo(text, priority);
              Get.back();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text('My Task'),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.fromARGB(255, 244, 243, 246), Color(0xFF2575FC)],
            ),
          ),
        ),
        actions: [
          Obx(
            () => IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: controller.todos.any((t) => t.isDone)
                  ? controller.deleteCompleted
                  : null,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 8,
        backgroundColor: const Color(0xFF2575FC),
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.todos.isEmpty) {
          return const Center(
            child: Text(
              'No task added.',
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.todos.length,
          itemBuilder: (context, index) {
            final todo = controller.todos[index];
            return CheckableTodoItem(
              todo: todo,
              onToggle: () => controller.toggleDone(todo),
              onDelete: () => controller.deleteTodo(todo),
            );
          },
        );
      }),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:to_do_application/controller/to_do_controller.dart';
// import 'package:to_do_application/widgets/checkable_todo_item.dart';

// import '../model/to_do_model.dart';


// class TodoScreen extends StatelessWidget {
//   TodoScreen({super.key});

//   final controller = Get.put(TodoController());

//   void _showAddDialog(BuildContext context) {
//     String text = '';
//     Priority priority = Priority.normal;

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Add Todo'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               decoration:
//                   const InputDecoration(labelText: 'Task'),
//               onChanged: (value) => text = value,
//             ),
//             const SizedBox(height: 12),
//             DropdownButton<Priority>(
//               value: priority,
//               items: Priority.values
//                   .map(
//                     (p) => DropdownMenuItem(
//                       value: p,
//                       child: Text(p.name.toUpperCase()),
//                     ),
//                   )
//                   .toList(),
//               onChanged: (value) {
//                 if (value != null) priority = value;
//               },
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               if (text.trim().isEmpty) return;
//               controller.createTodo(text, priority);
//               Get.back();
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('To Do List'),
//         actions: [
//           Obx(
//             () => IconButton(
//               icon: const Icon(Icons.delete),
//               onPressed: controller.todos.any((t) => t.isDone)
//                   ? controller.deleteCompleted
//                   : null,
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddDialog(context),
//         child: const Icon(Icons.add),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (controller.todos.isEmpty) {
//           return const Center(child: Text('No todos'));
//         }

//         return ListView(
//   children: controller.todos.map((todo) {
//     return CheckableTodoItem(
//       todo: todo,
//       onToggle: () => controller.toggleDone(todo),
//       onDelete: () => controller.deleteTodo(todo),
//     );
//   }).toList(),
// );
//       }),
//     );
//   }
// }
