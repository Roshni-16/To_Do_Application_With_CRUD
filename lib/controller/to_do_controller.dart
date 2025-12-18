
import 'package:get/get.dart';
import 'package:to_do_application/model/to_do_model.dart';


class TodoController extends GetxController {
  final todos = <TodoModel>[].obs;

  void addTodo(String text, Priority priority) {
    todos.add(
      TodoModel(
        id: DateTime.now().toString(),
        text: text,
        priority: priority,
      ),
    );
  }

  void toggleDone(TodoModel todo) {
    todo.isDone = !todo.isDone;
    todos.refresh();
  }

  void deleteTodo(TodoModel todo) {
    todos.remove(todo);
  }

  void deleteCompleted() {
    todos.removeWhere((t) => t.isDone);
  }
}



// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:get/get.dart';
// import '../model/to_do_model.dart';
// import '../services/amplify_todo_service.dart';

// class TodoController extends GetxController {
//   final _service = AmplifyTodoService();

//   final todos = <TodoModel>[].obs;
//   final isLoading = true.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchTodos();
//   }


// Future<void> fetchTodos() async {
//   isLoading.value = true;

//   // TEMP MOCK
//   todos.value = [
//     TodoModel(
//       id: '1',
//       text: 'Test Todo',
//       priority: Priority.normal,
//       isDone: false,
//     )
//   ];

//   isLoading.value = false;
// }
//   // Future<void> fetchTodos() async {
//   //   isLoading.value = true;
//   //   todos.value = await _service.fetchTodos();
//   //   isLoading.value = false;
//   // }

// Future<void> createTodo(String text, Priority priority) async {
//   safePrint('Creating todo: $text');
// }

//   // Future<void> addTodo(String text, Priority priority) async {
//   //   await _service.createTodo(text, priority);
//   //   fetchTodos();
//   // }

//   Future<void> toggleDone(TodoModel todo) async {
//     todo.isDone = !todo.isDone;
//     await _service.updateTodo(todo);
//     fetchTodos();
//   }

//   Future<void> deleteTodo(TodoModel todo) async {
//     await _service.deleteTodo(todo.id);
//     todos.remove(todo);
//   }

//   Future<void> deleteCompleted() async {
//     for (final todo in todos.where((t) => t.isDone)) {
//       await _service.deleteTodo(todo.id);
//     }
//     fetchTodos();
//   }
// }
