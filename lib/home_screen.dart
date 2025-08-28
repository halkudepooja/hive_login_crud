import 'package:flutter/material.dart';
import 'package:hive_login_crud/login_screen.dart';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box userBox;

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userBox');
  }

  void _addUser() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Add New User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () {
                final username = _usernameController.text.trim();
                final password = _passwordController.text.trim();

                if (username.isNotEmpty && password.isNotEmpty) {
                  if (!userBox.containsKey(username)) {
                    userBox.put(username, password);
                    setState(() {});
                    Navigator.pop(context);
                    _clearControllers();
                  } else {
                    _showMessage('Username already exists!');
                  }
                }
              },
              child: Text('Add'))
        ],
      ),
    );
  }

  void _editUser(String oldUsername) {
    _usernameController.text = oldUsername;
    _passwordController.text = userBox.get(oldUsername);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'New Username'),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'New Password'),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () {
                final newUsername = _usernameController.text.trim();
                final newPassword = _passwordController.text.trim();

                if (newUsername.isNotEmpty && newPassword.isNotEmpty) {
                  // If username changed, remove old and add new
                  if (newUsername != oldUsername) {
                    userBox.delete(oldUsername);
                  }
                  userBox.put(newUsername, newPassword);
                  setState(() {});
                  Navigator.pop(context);
                  _clearControllers();
                }
              },
              child: Text('Save'))
        ],
      ),
    );
  }

  void _deleteUser(String username) {
    userBox.delete(username);
    setState(() {});
  }

  void _clearControllers() {
    _usernameController.clear();
    _passwordController.clear();
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final users = userBox.keys.cast<String>().toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${widget.username}'),
        actions: [
          IconButton(
              icon: Icon(Icons.logout),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/');
              })
        ],
      ),
      body: users.isEmpty
          ? Center(child: Text('No users found'))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (_, index) {
                final username = users[index];
                final password = userBox.get(username);

                return ListTile(
                  title: Text(username),
                  subtitle: Text('Password: $password'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editUser(username)),
                      IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteUser(username)),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addUser,
        child: Icon(Icons.add),
        tooltip: 'Add User',
      ),
    );
  }
}
