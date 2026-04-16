class SecureBox<Tipe> {
  final Tipe _data;
  final String _pin;

  SecureBox(this._data, this._pin);

  // Perbaikan: Tambahkan '?' setelah 'Tipe' karena fungsi ini bisa return null
  Tipe? getData(String pin) => (pin == _pin) ? _data : null;
}

class Person {
  final String name;
  Person(this.name);
}

void main(List<String> args) {
  // 1. Menggunakan String
  var boxString = SecureBox<String>('Hello', '123');
  print(boxString.getData('321').toString()); // Output: null
  print(boxString.getData('123').toString()); // Output: Hello

  // 2. Menggunakan int
  var boxInt = SecureBox<int>(1000, '123');
  print(boxInt.getData('123').toString()); // Output: 1000

  // 3. Menggunakan DateTime
  var boxDateTime = SecureBox<DateTime>(DateTime.now(), '123');
  print(boxDateTime.getData('123').toString());

  // 4. Menggunakan Objek Person
  var bayu = SecureBox<Person>(Person('Bayu'), '123');
  // Menggunakan '?.' karena hasil getData bisa null
  print(bayu.getData('123')?.name);
}
