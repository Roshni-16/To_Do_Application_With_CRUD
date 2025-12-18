

// import 'dart:convert';
// import 'package:amplify_flutter/amplify_flutter.dart';
// import '../model/to_do_model.dart';


// class AmplifyTodoService {
//   Future<List<TodoModel>> fetchTodos() async {
//     final request = GraphQLRequest<String>(
//       document: '''
//       query ListTodos {
//         listTodos {
//           items {
//             id
//             text
//             priority
//             isDone
//           }
//         }
//       }
//       ''',
//     );

//     final response =
//         await Amplify.API.query(request: request).response;

//     final data = jsonDecode(response.data!);
//     final items = data['listTodos']['items'] as List;

//     return items.map((e) => TodoModel.fromJson(e)).toList();
//   }

//   Future<void> createTodo(
//       String text, Priority priority) async {
//     final request = GraphQLRequest<String>(
//       document: '''
//       mutation CreateTodo {
//         createTodo(input: {
//           text: "$text"
//           priority: "${priority.name}"
//           isDone: false
//         }) {
//           id
//         }
//       }
//       ''',
//     );

//     await Amplify.API.mutate(request: request).response;
//   }

//   Future<void> updateTodo(TodoModel todo) async {
//     final request = GraphQLRequest<String>(
//       document: '''
//       mutation UpdateTodo {
//         updateTodo(input: {
//           id: "${todo.id}"
//           isDone: ${todo.isDone}
//         }) {
//           id
//         }
//       }
//       ''',
//     );

//     await Amplify.API.mutate(request: request).response;
//   }

//   Future<void> deleteTodo(String id) async {
//     final request = GraphQLRequest<String>(
//       document: '''
//       mutation DeleteTodo {
//         deleteTodo(input: { id: "$id" }) {
//           id
//         }
//       }
//       ''',
//     );

//     await Amplify.API.mutate(request: request).response;
//   }
// }
