import 'package:flutter/material.dart';
import 'package:toko_merchendise_hmif/controller/userController.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userController = UserController();
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Toko Merchandise",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
            )),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Silakan masukkan email Anda';
                        }
                        if (!value.contains('@gmail.com')) {
                          return 'Hanya gmail.com yang diizinkan';
                        }
                        return null; 
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
              },
              child: const Text('Registrasi Di Sini'),
            ),
          ],
        ),
      ),
    );
  }
}
 
                  