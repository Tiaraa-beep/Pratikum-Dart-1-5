import 'dart:io';

void main(List<String> args) {
  int a, b, c;

  try {
    stdout.write('Masukkan nilai a: ');
    // Menggunakan '!' karena kita yakin input tidak null,
    // atau gunakan '??' untuk memberikan nilai default
    a = int.parse(stdin.readLineSync() ?? '0');

    stdout.write('Masukkan nilai b: ');
    b = int.parse(stdin.readLineSync() ?? '0');

    // Operasi pembagian bulat
    c = a ~/ b;
    print('$a ~/ $b = $c');
  } on UnsupportedError catch (exception, stackTrace) {
    // Menangani pembagian dengan nol
    print('SALAH: terjadi pembagian dengan nilai nol.');
    print('Jenis eksepsi: $exception');
    print('Stacktrace: $stackTrace');
  } on FormatException {
    // Menangani jika input bukan angka
    print('SALAH: Input yang dimasukkan harus berupa angka.');
  } catch (e) {
    // Menangani error umum lainnya
    print('Terjadi kesalahan: $e');
  }
}
