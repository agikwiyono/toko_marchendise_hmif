import 'package:flutter/material.dart';
import 'package:toko_merchendise_hmif/controller/userController.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Registrasi akun",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
            )),
          ],
        ),
      ),
    );
  }
  
}