import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/keranjang_controller.dart';
import 'package:pas_flutter/model/makanan_model.dart';
import 'package:pas_flutter/utils/rupiah_formatter.dart';

class TransaksiPage extends StatelessWidget {
  const TransaksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final makanan = _makananDariArguments();

    if (makanan == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detail Makanan'),
        ),
        body: const Center(
          child: Text('Data makanan tidak ditemukan'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Makanan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: _DetailMakananCard(makanan: makanan),
      ),
      bottomNavigationBar: _TombolTambahKeranjang(makanan: makanan),
    );
  }

  MakananModel? _makananDariArguments() {
    final arguments = Get.arguments;

    return arguments is MakananModel ? arguments : null;
  }
}

class _DetailMakananCard extends StatelessWidget {
  final MakananModel makanan;

  const _DetailMakananCard({required this.makanan});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                makanan.gambar,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[200],
                  child: const Icon(
                    Icons.broken_image,
                    size: 50,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              makanan.namaMakanan,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Harga: ${formatRupiah(makanan.harga)}',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Deskripsi:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(makanan.deskripsi),
          ],
        ),
      ),
    );
  }
}

class _TombolTambahKeranjang extends StatelessWidget {
  final MakananModel makanan;

  const _TombolTambahKeranjang({required this.makanan});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Get.find<KeranjangController>().tambah(makanan);
              Get.snackbar(
                'Keranjang',
                '${makanan.namaMakanan} ditambahkan ke keranjang',
                duration: const Duration(seconds: 1),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text(
              'Tambah ke Keranjang',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}
