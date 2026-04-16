import 'dart:io';

void main(List<String> args) {
  List<String> days = [
    'Minggu',
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
  ];

  int index;

  try {
    stdout.write('Masukkan nomor hari: ');

    // Perbaikan Null Safety: tambahkan '??' untuk menangani input kosong
    // dan pastikan input dimasukkan ke variabel di dalam blok try
    String input = stdin.readLineSync() ?? '';
    index = int.parse(input);

    // Mengambil data dari list
    print('Hari ke-$index adalah ${days[index - 1]}');
  } catch (exception, stackTrace) {
    // Menangkap error jika index di luar jangkauan (RangeError)
    // atau input bukan angka (FormatException)
    print('SALAH: terjadi kesalahan input atau nomor hari tidak tersedia.');
    print('Jenis eksepsi: $exception');
    print('Stacktrace: $stackTrace');
  }
}
