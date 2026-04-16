import 'dart:io';

// Membuat custom exception
class NegativeError implements Exception {
  // Gunakan '?' agar message boleh bernilai null,
  // atau beri nilai awal jika tidak ingin nullable
  String? message;
  NegativeError([this.message]);

  @override
  String toString() => message ?? "NegativeError: Nilai tidak boleh negatif";
}

void main(List<String> args) {
  int a;

  try {
    stdout.write('Masukkan bilangan non-negatif: ');

    // Perbaikan Null Safety pada readLineSync
    String input = stdin.readLineSync() ?? '';
    a = int.parse(input);

    if (a < 0) {
      // Melempar custom exception yang sudah dibuat
      throw NegativeError('Nilai $a adalah negatif.');
    }

    print('Anda memasukkan nilai $a.');
  } on FormatException catch (exception) {
    print('SALAH: nilai yang dimasukkan bukan bilangan.');
  } on NegativeError catch (exception) {
    // Menangkap custom exception kita sendiri
    print('SALAH: anda memasukkan nilai negatif.');
    print('Pesan error: $exception');
  } catch (exception, stackTrace) {
    print('SALAH: terjadi eksepsi bertipe $exception.');
  }
}
