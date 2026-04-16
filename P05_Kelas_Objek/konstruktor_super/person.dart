class Person {
  String name;

  // Menggunakan default value 'no_name'
  Person({this.name = 'no_name'}) {
    print('constructor Person dipanggil');
  }
}
