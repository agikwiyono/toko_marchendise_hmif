import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toko_merchendise_hmif/controller/userController.dart';
import 'package:toko_merchendise_hmif/views/barang.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = "";
  
  get nama => null;

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Selamat datang, $nama"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context,
                 MaterialPageRoute(builder: (BuildContext context) => HalamanBarang())
                 );
              }, 
              child: Text("Lihat Data Barang"),
            )
          ],
        ),
      ),
    );
  }
}