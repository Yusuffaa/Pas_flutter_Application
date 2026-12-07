import 'package:flutter_test/flutter_test.dart';
import 'package:pas_flutter/controller/keranjang_controller.dart';
import 'package:pas_flutter/model/makanan_model.dart';

void main() {
  group('KeranjangController', () {
    late KeranjangController controller;

    setUp(() {
      controller = KeranjangController();
    });

    test('menghitung persentase diskon bertingkat', () {
      expect(KeranjangController.hitungPersentaseDiskon(0), 0);
      expect(KeranjangController.hitungPersentaseDiskon(50000), 0);
      expect(KeranjangController.hitungPersentaseDiskon(50001), 4);
      expect(KeranjangController.hitungPersentaseDiskon(149999), 4);
      expect(KeranjangController.hitungPersentaseDiskon(150000), 10);
      expect(KeranjangController.hitungPersentaseDiskon(200000), 10);
      expect(KeranjangController.hitungPersentaseDiskon(200001), 14);
      expect(KeranjangController.hitungPersentaseDiskon(210000), 14);
      expect(KeranjangController.hitungPersentaseDiskon(210001), 21);
    });

    test('menambah item dan menghitung ringkasan pembayaran', () {
      final makanan = _makanan(harga: 25000);

      controller.tambah(makanan);
      controller.tambah(makanan);

      expect(controller.items.length, 1);
      expect(controller.items.first.jumlah, 2);
      expect(controller.subtotal, 50000);
      expect(controller.ringkasan.persentaseDiskon, 0);

      controller.tambahJumlah(makanan.id);

      expect(controller.items.first.jumlah, 3);
      expect(controller.subtotal, 75000);
      expect(controller.ringkasan.persentaseDiskon, 4);
      expect(controller.ringkasan.nominalDiskon, 3000);
      expect(controller.ringkasan.subtotalSetelahDiskon, 72000);
      expect(controller.ringkasan.ppn, 3600);
      expect(controller.ringkasan.totalPembayaran, 75600);
    });

    test('mengurangi jumlah hingga nol otomatis menghapus item', () {
      final makanan = _makanan();

      controller.tambah(makanan);
      controller.kurangiJumlah(makanan.id);

      expect(controller.items, isEmpty);
      expect(controller.jumlahItem, 0);
    });

    test('menghapus item tertentu dari keranjang', () {
      final makananPertama = _makanan(id: 1);
      final makananKedua = _makanan(id: 2, harga: 30000);

      controller.tambah(makananPertama);
      controller.tambah(makananKedua);
      controller.hapus(makananPertama.id);

      expect(controller.items.length, 1);
      expect(controller.items.first.makanan.id, makananKedua.id);
    });
  });
}

MakananModel _makanan({int id = 1, int harga = 25000}) {
  return MakananModel(
    id: id,
    namaMakanan: 'Nasi Goreng',
    harga: harga,
    deskripsi: 'Nasi goreng spesial',
    gambar: 'https://example.com/makanan.jpg',
  );
}
