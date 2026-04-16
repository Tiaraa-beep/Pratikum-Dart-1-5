class Character {
  // Tambahkan = 0 agar tidak dianggap null
  int _healthPoint = 0;

  int get healthPoint => _healthPoint;
  set healthPoint(int value) {
    _healthPoint = value.abs();
  }
}
