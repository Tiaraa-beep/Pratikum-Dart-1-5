class Character {
  int _healthPoint = 0;

  int get healthPoint => _healthPoint;

  set healthPoint(int value) {
    // Menggunakan .abs() agar nilai negatif tetap menjadi positif
    _healthPoint = value.abs();
  }
}
