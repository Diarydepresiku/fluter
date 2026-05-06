import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // Kita gunakan warna hijau sesuai tema di gambar sebelumnya
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Menggunakan warna hijau [800] seperti di gambar
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
        leading: const Icon(Icons.home),
        title: const Text('Flutter Layout'),
      ),
      // BAGIAN YANG DIMODIFIKASI (Gabungan dari gambar)
      body: Container(
        margin: const EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            const Row(
              children: <Widget>[
                Icon(Icons.archive),
                SizedBox(width: 8), // Memberi sedikit jarak antara ikon dan teks
                Text(
                  'Artikel Terbaru',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10), // Jarak antara judul dan kartu
            Card(
              child: Column(
                children: <Widget>[
                  Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/Borobudur_Temple.jpg/320px-Borobudur_Temple.jpg',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Candi Borobudur',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}