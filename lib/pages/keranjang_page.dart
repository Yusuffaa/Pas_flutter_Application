import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/keranjang_controller.dart';
import 'package:pas_flutter/model/keranjang_model.dart';
import 'package:pas_flutter/utils/rupiah_formatter.dart';

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});

  KeranjangController get controller => Get.find<KeranjangController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return const _KeranjangKosong();
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: controller.items.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = controller.items[index];

                  return _ItemKeranjangCard(
                    item: item,
                    onTambah: () =>
                        controller.tambahJumlah(item.makanan.id),
                    onKurang: () =>
                        controller.kurangiJumlah(item.makanan.id),
                    onHapus: () => controller.hapus(item.makanan.id),
                  );
                },
              ),
            ),
            _RingkasanPembayaranCard(
              ringkasan: controller.ringkasan,
            ),
          ],
        );
      }),
    );
  }
}

class _KeranjangKosong extends StatelessWidget {
  const _KeranjangKosong();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 72,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 12),
            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Tambahkan makanan dari halaman daftar menu.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.restaurant_menu),
              label: const Text('Kembali ke Menu'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemKeranjangCard extends StatelessWidget {
  final KeranjangItem item;
  final VoidCallback onTambah;
  final VoidCallback onKurang;
  final VoidCallback onHapus;

  const _ItemKeranjangCard({
    required this.item,
    required this.onTambah,
    required this.onKurang,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _GambarMakanan(url: item.makanan.gambar),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.makanan.namaMakanan,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Harga satuan: ${formatRupiah(item.makanan.harga)}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus',
                  onPressed: onHapus,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'Jumlah',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(width: 8),
                _TombolJumlah(
                  icon: Icons.remove,
                  onPressed: onKurang,
                ),
                SizedBox(
                  width: 32,
                  child: Text(
                    '${item.jumlah}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                _TombolJumlah(
                  icon: Icons.add,
                  onPressed: onTambah,
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Subtotal',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      formatRupiah(item.subtotal),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GambarMakanan extends StatelessWidget {
  final String url;

  const _GambarMakanan({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: 56,
          height: 56,
          color: Colors.grey[200],
          child: const Icon(Icons.fastfood, color: Colors.grey),
        ),
      ),
    );
  }
}

class _TombolJumlah extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _TombolJumlah({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      height: 32,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(
          minWidth: 32,
          minHeight: 32,
        ),
        visualDensity: VisualDensity.compact,
        iconSize: 18,
        onPressed: onPressed,
        icon: Icon(icon),
      ),
    );
  }
}

class _RingkasanPembayaranCard extends StatelessWidget {
  final RingkasanPembayaran ringkasan;

  const _RingkasanPembayaranCard({required this.ringkasan});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _BarisRingkasan(
              label: 'Total Harga (Sebelum Diskon)',
              nilai: formatRupiah(ringkasan.subtotal),
            ),
            const SizedBox(height: 6),
            _BarisRingkasan(
              label: 'Diskon',
              nilai: '${ringkasan.persentaseDiskon}%',
            ),
            const SizedBox(height: 6),
            _BarisRingkasan(
              label: 'Potongan Diskon',
              nilai: '- ${formatRupiah(ringkasan.nominalDiskon)}',
            ),
            const SizedBox(height: 6),
            _BarisRingkasan(
              label: 'Subtotal Setelah Diskon',
              nilai: formatRupiah(ringkasan.subtotalSetelahDiskon),
            ),
            const SizedBox(height: 6),
            _BarisRingkasan(
              label: 'PPN (5%)',
              nilai: '+ ${formatRupiah(ringkasan.ppn)}',
            ),
            const Divider(height: 20),
            _BarisRingkasan(
              label: 'Total Pembayaran',
              nilai: formatRupiah(ringkasan.totalPembayaran),
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _BarisRingkasan extends StatelessWidget {
  final String label;
  final String nilai;
  final bool isTotal;

  const _BarisRingkasan({
    required this.label,
    required this.nilai,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isTotal ? 17 : 14,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );

    return Row(
      children: [
        Expanded(
          child: Text(label, style: style),
        ),
        Text(nilai, style: style),
      ],
    );
  }
}
