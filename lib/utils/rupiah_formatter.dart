String formatRupiah(int nominal) {
  final digit = nominal.abs().toString();
  final buffer = StringBuffer();

  for (var i = 0; i < digit.length; i++) {
    if (i > 0 && (digit.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digit[i]);
  }

  return 'Rp $buffer';
}
