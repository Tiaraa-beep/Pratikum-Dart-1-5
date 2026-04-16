import 'dart:io';

void main(List<String> args) {
  int a, b, c;

  try {
    stdout.write('Masukkan nilai a: ');
    a = int.parse(stdin.readLineSync() ?? '0');

    stdout.write('Masukkan nilai b: ');
    b = int.parse(stdin.readLineSync() ?? '0');

    c = a ~/ b;
    print('$a ~/ $b = $c');
  } on FormatException catch (exception, stackTrace) {
    // Menangani jika input bukan angka
    print('SALAH: nilai yang dimasukkan bukan bilangan.');
    print('Detail: $exception');
  } on UnsupportedError catch (exception, stackTrace) {
    // Menangani pembagian dengan nol (Pengganti IntegerDivisionByZeroException)
    print('SALAH: terjadi pembagian dengan nilai nol.');
    print('Detail: $exception');
  } catch (exception, stackTrace) {
    // Menangani semua jenis error lainnya
    print('SALAH: terjadi eksepsi bertipe $exception.');
  } finally {
    print('Selesai...');
  }
}
