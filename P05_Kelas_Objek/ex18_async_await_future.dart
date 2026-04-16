void main(List<String> args) async {
  var p = Person();

  print('job 1');
  print('job 2');

  // Menjalankan fungsi sinkronus (Synchronous)
  p.getData();
  print('job 3 : ' + p.name);

  print('job 4');

  // Mengambil angka mode dari argumen terminal (misal: dart nama_file.dart 2)
  // Jika tidak ada argumen, otomatis menggunakan mode 1
  int mode = (args.isNotEmpty) ? int.parse(args[0]) : 1;

  if (mode == 1) {
    // MODE ASYNC-AWAIT (Menunggu proses selesai baru lanjut)
    await p.getDataAsync();
    print('job 5 : ' + p.name);
    print('job 6');
  } else if (mode == 2) {
    // MODE THEN (Lanjut ke baris berikutnya tanpa menunggu proses async selesai)
    p.getDataAsync().then((_) {
      print('job 5 : ' + p.name);
    });
    print('job 6');
  }
}

class Person {
  String name = 'default name';

  void getData() {
    name = 'Joko';
    print('get data [done]');
  }

  Future<void> getDataAsync() async {
    // Menyimulasikan delay proses selama 3 detik
    await Future.delayed(Duration(seconds: 3));
    name = 'Badu';
    print('get data async [done]');
  }
}
