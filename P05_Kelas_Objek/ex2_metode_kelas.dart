class Point {
  // Gunakan 'late' karena nilai akan diisi nanti melalui method setLocation
  late int x;
  late int y;

  void setLocation(int xValue, int yValue) {
    x = xValue;
    y = yValue;
  }
}

void main(List<String> args) {
  Point a;
  a = Point();

  // Memanggil method untuk mengisi nilai x dan y
  a.setLocation(2, 3);

  print('Titik a terletak di koordinat (${a.x}, ${a.y})');
}
