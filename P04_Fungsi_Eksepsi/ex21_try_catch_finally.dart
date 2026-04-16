import 'dart:io';

void main(List<String> args) {
  int a, b, c;

  try {
    stdout.write('Masukkan nilai a: ');
    // Perbaikan Null Safety menggunakan operator '!' atau '??'
    a = int.parse(stdin.readLineSync() ?? '0');

    stdout.write('Masukkan nilai b: ');
    b = int.parse(stdin.readLineSync() ?? '0');

    // Menggunakan pembagian bulat
    c = a ~/ b;
    print('$a ~/ $b = $c');
  } catch (exception, stackTrace) {
    // Menangkap semua jenis error (pembagian nol atau salah format input)
    print('SALAH: terjadi kesalahan dalam operasi.');
    print('Jenis eksepsi: $exception');
    print('Stacktrace: $stackTrace');
  } finally {
    // Blok ini akan SELALU dijalankan, baik ada error maupun tidak
    print('Bagian finalisasi');
  }
}
