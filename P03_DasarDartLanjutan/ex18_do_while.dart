import 'dart:io';

const String USERNAME = 'admin';
const String PASSWORD = 'demo123';

void main(List<String> args) {
  int i = 0;
  do {
    print('Baris $i');
    i++;
  } while (i < 5);

  String username, password;
  bool ok = false;

  do {
    stdout.write('Username: ');
    username = stdin.readLineSync() ?? ''; // Menangani null input
    stdout.write('Password: ');
    password = stdin.readLineSync() ?? ''; // Menangani null input

    if (username == USERNAME && password == PASSWORD) {
      ok = true;
    } else {
      print('Username/password salah. Silahkan ulangi!\n');
    }
  } while (!ok);

  print('Selamat, anda berhasil login!');
}
