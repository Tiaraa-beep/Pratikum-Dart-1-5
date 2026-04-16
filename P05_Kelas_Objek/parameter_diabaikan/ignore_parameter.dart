class Mahasiswa {
  String name;
  // Menambahkan '?' karena parameter ini opsional (bisa null)
  Function(String name)? doingHobby;

  Mahasiswa(this.name, {this.doingHobby});

  void takeARest() {
    // Memanggil fungsi hanya jika tidak null
    if (doingHobby != null) {
      doingHobby!(
        name,
      ); // Menggunakan '!' untuk meyakinkan Dart bahwa ini tidak null
    }
  }
}
