import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_application/ui/to_do_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      home: TodoScreen(),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
// import 'package:amplify_api/amplify_api.dart';
// import 'package:to_do_application/amplifyconfiguration.dart';
// import 'package:to_do_application/ui/to_do_screen.dart';



// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   try {
//     await Amplify.addPlugins([
//       AmplifyAuthCognito(),
//       AmplifyAPI(),
//     ]);

//     await Amplify.configure(amplifyconfig);
//   } on AmplifyAlreadyConfiguredException {
//     // Safe to ignore
//   }

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: TodoScreen(),
//     );
//   }
// }

