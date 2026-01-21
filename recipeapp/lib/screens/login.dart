import 'package:flutter/material.dart';
import 'package:recipeapp/screens/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final user = TextEditingController();
  final pass = TextEditingController();

  login() async {
    if (user.text == 'admin' && pass.text == '1234') {
      final p = await SharedPreferences.getInstance();
      await p.setString('user', 'admin');
      if (!mounted) return;
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (__) => const Home()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.restaurant,
              size: 50,
              color: Colors.orange,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: user,
              decoration: const InputDecoration(
                  labelText: 'Admin User', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: pass,
              decoration: const InputDecoration(
                  labelText: 'Password', border: OutlineInputBorder()),
              obscureText: true,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: login,
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50)),
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}
