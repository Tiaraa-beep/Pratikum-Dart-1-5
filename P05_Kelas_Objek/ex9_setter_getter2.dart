class Point {
  int _x;
  int _y;

  // Menggunakan Initializer List agar Null Safety terpenuhi
  Point() : _x = 0, _y = 0;

  // Named Constructor diperbaiki (menghapus angka 8 dan menggunakan sintaks ringkas)
  Point.createInstance(this._x, this._y);

  void setLocation(int xValue, int yValue) {
    _x = xValue;
    _y = yValue;
  }

  // Setter menggunakan Arrow Syntax
  set x(int value) => _x = value;
  set y(int value) => _y = value;

  // Getter menggunakan Arrow Syntax
  int get x => _x;
  int get y => _y;
}

void main(List<String> args) {
  Point a;
  a = Point();

  a.x = 2; // Memanggil setter x
  a.y = 3; // Memanggil setter y

  print('Titik a terletak di koordinat (${a.x}, ${a.y})');
}
