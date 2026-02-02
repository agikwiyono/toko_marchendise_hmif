import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:latihan_uts/controller/barangController.dart';
import 'package:latihan_uts/models/barang.dart';

class HalamanBarang extends StatefulWidget {
  const HalamanBarang({super.key});

  @override
  State<HalamanBarang> createState() => _HalamanBarangState();
}

class _HalamanBarangState extends State<HalamanBarang> {
  final BarangController barangController = BarangController();
  bool isLoading = true;
  List<Barang> listBarang = [];

  @override
  void initState() {
    super.initState();
    bacaData();
  }

  void bacaData() async {
    try {
      String data = await barangController.fectData("");
      final jsonResponse = jsonDecode(data);
      if (jsonResponse['data'] is List) {
        List<dynamic> barangData = jsonResponse['data'];
        setState(() {
          listBarang = barangData.map((item) => Barang.fromJson(item)).toList();
          isLoading = false;
        });
      } else {
        throw 'Format data tidak sesuai';
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memuat data: $e')),
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Barang'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : daftarBarang(),
    );
  }

  Widget daftarBarang() {
    if (listBarang.isEmpty) {
      return const Center(child: Text('Tidak ada data barang untuk ditampilkan.'));
    } else {
      return ListView.builder(
        itemCount: listBarang.length,
        itemBuilder: (BuildContext context, int index) {
          final barang = listBarang[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              title: Text(barang.nama),
              subtitle: Text(barang.deskripsi),
              // leading: CircleAvatar(backgroundImage: NetworkImage(barang.imageUrl)),
            ),
          );
        },
      );
    }
  }
}