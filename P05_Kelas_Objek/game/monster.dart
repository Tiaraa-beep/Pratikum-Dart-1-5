import 'character.dart';

abstract class Monster extends Character {
  String eatHuman() => 'Grr... Delicious... Yummy..';

  // Kontrak yang harus diisi oleh semua jenis monster
  String move();
}
