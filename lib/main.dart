import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive_login_crud/home_screen.dart';
import 'package:hive_login_crud/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('userBox');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hive Curd Login",
      theme: ThemeData(primarySwatch: Colors.purple),
      initialRoute: '/',
      routes: {
        '/': (_) => LoginPage(),
        '/home': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as String;
          return HomeScreen(username: args);
        }
      },
    );
  }
}


