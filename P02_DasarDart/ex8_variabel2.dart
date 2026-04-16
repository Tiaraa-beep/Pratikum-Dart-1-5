void main(List<String> args) {
  int? x; // nullable supaya bisa null (sesuai konsep modul)

  print(x is Null); // Memeriksa apakah x null
  print(x); // Mencetak nilai x (null pada awalnya)

  x = 1; // Memberikan nilai ke x
  print(x is Null); // Memeriksa apakah x null setelah diberi nilai
  print(x is int); // Memeriksa apakah x bertipe int
  print(x); // Mencetak nilai x yang sekarang sudah 1
}
