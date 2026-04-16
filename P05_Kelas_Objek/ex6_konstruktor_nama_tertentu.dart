class Point {
  int x;
  int y;

  // Constructor utama (Default Constructor)
  // Menggunakan Initializer List (titik dua) untuk menjamin nilai terisi
  Point() : x = 0, y = 0;

  // Named Constructor
  Point.createInstance(int x, int y) : this.x = x, this.y = y;

  void setLocation(int xValue, int yValue) {
    this.x = xValue;
    this.y = yValue;
  }
}

void main(List<String> args) {
  Point a, b;

  // Menggunakan constructor default
  a = Point();
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');

  // Menggunakan named constructor
  b = Point.createInstance(2, 3);
  print('Titik b terletak di koordinat (${b.x}, ${b.y})');
}
