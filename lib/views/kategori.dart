import 'dart:convert';

import 'package:flutter/material.dart';

import '../controller/kategori_controller.dart';
import '../models/kategori.dart';

class HalamanKategori extends StatefulWidget {
  const HalamanKategori({super.key});

  @override
  State<HalamanKategori> createState() => _HalamanKategoriState();
}

class _HalamanKategoriState extends State<HalamanKategori> {
  KategoriController kategoriController = KategoriController();
  List<Kategori> listKategori = [];

  @override
  void initState() {
    super.initState();
    bacaData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Kategori')),
      body: DaftarKategori(),
    );
  }

  bacaData() async {
    Future<String> data = kategoriController.fetchData();
    data.then((value) {
      Map json = jsonDecode(value);
      for (var item in json['data']) {
        listKategori.add(Kategori.fromJson(item));
      }
      setState(() {});
    });
  }

  Widget DaftarKategori() {
    if (listKategori.isEmpty) {
      return Center(child: CircularProgressIndicator());
    } else {
      return ListView.builder(
        itemCount: listKategori.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text(listKategori[index].nama),
            subtitle: Text(listKategori[index].deskripsi),
          );
        },
      );
    }
  }
}
