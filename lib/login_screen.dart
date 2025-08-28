import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_login_crud/home_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();
  Box userBox  = Hive.box('userBox');
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isLogin ? 'Login' : 'Register', style: TextStyle(color: Colors.white),),

      backgroundColor: Colors.purple,),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _userNameController,
              decoration: InputDecoration(
                label: Text("User Name"),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLogin ? _login : _register,
              child: Text(isLogin ? 'Login' : 'Register'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  isLogin = !isLogin;
                });
              },
              child: Text(
                isLogin
                    ? "Don't have an account? Register"
                    : "Already have an account? Login",
              ),
            )
          ],
        ),
      ),
    );
  }

  void _register() {
    final username = _userNameController.text.trim();
    final password = _passwordController.text.trim();

    if (userBox.containsKey(username)) {
      _showMessage("Username already exists!");
    } else {
      userBox.put(username, password);
      _showMessage("User registered successfully!");
      setState(() {
        isLogin = true;
      });
    }
  }

void _login() {
  final username = _userNameController.text.trim();
  final password = _passwordController.text.trim();

  if (userBox.containsKey(username)) {
    final storedPassword = userBox.get(username);
    if (password == storedPassword) {
      Navigator.pushReplacementNamed(context, '/home', arguments: username);

    } else {
      _showMessage("Incorrect password!");
    }
  } else {
    _showMessage("User not found!");
  }
}

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      duration: Duration(seconds: 2),
    ));
  }
}
