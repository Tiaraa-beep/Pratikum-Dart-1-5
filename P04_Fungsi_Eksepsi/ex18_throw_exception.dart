import 'dart:io';

void main(List<String> args) {
  int a, b, c;

  // Meminta input dari pengguna dan memastikan input tidak null
  stdout.write('Masukkan nilai a: ');
  a = int.parse(stdin.readLineSync()!);

  stdout.write('Masukkan nilai b: ');
  b = int.parse(stdin.readLineSync()!);

  // Menangani pembagian dengan nol
  if (b == 0) {
    throw Exception('SALAH: terdapat pembagian dengan nilai nol.');
  }

  c = a ~/ b; // Pembagian dengan hasil integer
  print('$a ~/ $b = $c');
}
