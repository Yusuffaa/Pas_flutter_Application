import 'package:pas_flutter/model/makanan_model.dart';

class KeranjangItem {
  final MakananModel makanan;
  final int jumlah;

  const KeranjangItem({
    required this.makanan,
    this.jumlah = 1,
  });

  int get subtotal => makanan.harga * jumlah;

  KeranjangItem copyWith({int? jumlah}) {
    return KeranjangItem(
      makanan: makanan,
      jumlah: jumlah ?? this.jumlah,
    );
  }
}

class RingkasanPembayaran {
  final int subtotal;
  final int persentaseDiskon;
  final int nominalDiskon;
  final int subtotalSetelahDiskon;
  final int ppn;
  final int totalPembayaran;

  const RingkasanPembayaran({
    required this.subtotal,
    required this.persentaseDiskon,
    required this.nominalDiskon,
    required this.subtotalSetelahDiskon,
    required this.ppn,
    required this.totalPembayaran,
  });
}
