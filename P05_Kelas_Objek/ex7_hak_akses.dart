class Point {
  int _x;
  int _y;

  // Default Constructor dengan Initializer List
  Point() : _x = 0, _y = 0;

  // Named Constructor
  Point.createInstance(int x, int y) : _x = x, _y = y;

  void setLocation(int xValue, int yValue) {
    this._x = xValue;
    this._y = yValue;
  }

  // Metode untuk menggandakan objek (Clone)
  Point clone() {
    return Point.createInstance(this._x, this._y);
  }

  // Getter (Opsional) - Agar x dan y bisa dibaca dengan rapi dari luar
  int get x => _x;
  int get y => _y;
}

void main(List<String> args) {
  Point a, b, c;

  a = Point();
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');

  b = Point.createInstance(2, 3);
  print('Titik b terletak di koordinat (${b.x}, ${b.y})');

  // Mengkloning objek b ke c
  c = b.clone();
  print('Titik c terletak di koordinat (${c.x}, ${c.y})');
}
