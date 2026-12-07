import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/home_controller.dart';
import 'package:pas_flutter/controller/keranjang_controller.dart';
import 'package:pas_flutter/model/makanan_model.dart';
import 'package:pas_flutter/utils/rupiah_formatter.dart';
import '../routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(HomeController());

  KeranjangController get keranjang => Get.find<KeranjangController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Makanan"),
        actions: const [
          _TombolKeranjang(),
        ],
      ),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(() {
          if (controller.listMakanan.isEmpty) {
            return const Center(
              child: Text("Tidak ada data makanan"),
            );
          }

          return ListView.builder(
            itemCount: controller.listMakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.listMakanan[index];

              return _KartuMakanan(
                makanan: makanan,
                onTap: () {
                  Get.toNamed(
                    Routes.transaksi,
                    arguments: makanan,
                  );
                },
                onTambah: () => keranjang.tambah(makanan),
              );
            },
          );
        }),
      ),
    );
  }
}

class _TombolKeranjang extends StatelessWidget {
  const _TombolKeranjang();

  @override
  Widget build(BuildContext context) {
    final keranjang = Get.find<KeranjangController>();

    return Obx(() {
      final jumlah = keranjang.jumlahItem;

      return Badge.count(
        count: jumlah,
        isLabelVisible: jumlah > 0,
        child: IconButton(
          tooltip: 'Keranjang',
          icon: const Icon(Icons.shopping_cart_outlined),
          onPressed: () => Get.toNamed(Routes.keranjang),
        ),
      );
    });
  }
}

class _KartuMakanan extends StatelessWidget {
  final MakananModel makanan;
  final VoidCallback onTap;
  final VoidCallback onTambah;

  const _KartuMakanan({
    required this.makanan,
    required this.onTap,
    required this.onTambah,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: ListTile(
          leading: _GambarMenu(url: makanan.gambar),
          title: Text(
            makanan.namaMakanan,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            formatRupiah(makanan.harga),
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Tambah ke keranjang',
                onPressed: onTambah,
                icon: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.blue,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GambarMenu extends StatelessWidget {
  final String url;

  const _GambarMenu({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: 50,
          height: 50,
          color: Colors.grey[200],
          child: const Icon(Icons.fastfood, color: Colors.grey),
        ),
      ),
    );
  }
}
