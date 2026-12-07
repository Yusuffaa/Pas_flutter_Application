import 'package:get/get.dart';
import 'package:pas_flutter/model/keranjang_model.dart';
import 'package:pas_flutter/model/makanan_model.dart';

class KeranjangController extends GetxController {
  final items = <KeranjangItem>[].obs;

  int get jumlahItem => items.fold(
        0,
        (total, item) => total + item.jumlah,
      );

  int get subtotal => items.fold(
        0,
        (total, item) => total + item.subtotal,
      );

  RingkasanPembayaran get ringkasan {
    final totalHarga = subtotal;
    final persen = hitungPersentaseDiskon(totalHarga);
    final potongan = totalHarga * persen ~/ 100;
    final setelahDiskon = totalHarga - potongan;
    final ppn = setelahDiskon * 5 ~/ 100;

    return RingkasanPembayaran(
      subtotal: totalHarga,
      persentaseDiskon: persen,
      nominalDiskon: potongan,
      subtotalSetelahDiskon: setelahDiskon,
      ppn: ppn,
      totalPembayaran: setelahDiskon + ppn,
    );
  }

  void tambah(MakananModel makanan) {
    final index = _cariIndex(makanan.id);

    if (index == -1) {
      items.add(KeranjangItem(makanan: makanan));
      return;
    }

    _tambahJumlahPada(index);
  }

  void tambahJumlah(int makananId) {
    final index = _cariIndex(makananId);

    if (index == -1) return;

    _tambahJumlahPada(index);
  }

  void kurangiJumlah(int makananId) {
    final index = _cariIndex(makananId);

    if (index == -1) return;

    final jumlahBaru = items[index].jumlah - 1;

    if (jumlahBaru <= 0) {
      items.removeAt(index);
      return;
    }

    items[index] = items[index].copyWith(jumlah: jumlahBaru);
  }

  void hapus(int makananId) {
    items.removeWhere((item) => item.makanan.id == makananId);
  }

  void hapusSemua() {
    items.clear();
  }

  int _cariIndex(int makananId) {
    return items.indexWhere((item) => item.makanan.id == makananId);
  }

  void _tambahJumlahPada(int index) {
    items[index] = items[index].copyWith(
      jumlah: items[index].jumlah + 1,
    );
  }

  /// Diskon dihitung bertingkat: setiap batas yang terlewati dijumlahkan.
  static int hitungPersentaseDiskon(int subtotal) {
    var persen = 0;

    if (subtotal > 50000) persen += 4;
    if (subtotal >= 150000) persen += 6;
    if (subtotal > 200000) persen += 4;
    if (subtotal > 210000) persen += 7;

    return persen;
  }
}
