class Point {
  int _x;
  int _y;

  // Gunakan Initializer List agar Null Safety terpenuhi
  Point() : _x = 0, _y = 0;

  Point.createInstance(int x, int y) : _x = x, _y = y;

  void setLocation(int xValue, int yValue) {
    _x = xValue;
    _y = yValue;
  }

  // Setter: Digunakan saat kita menulis 'a.x = 2'
  set x(int value) {
    _x = value;
  }

  set y(int value) {
    _y = value;
  }

  // Getter: Digunakan saat kita membaca 'a.x'
  int get x {
    return _x;
  }

  int get y {
    return _y;
  }
}

void main(List<String> args) {
  Point a;
  a = Point();

  // Memanggil SETTER
  a.x = 2;
  a.y = 3;

  // Memanggil GETTER di dalam print
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');
}
