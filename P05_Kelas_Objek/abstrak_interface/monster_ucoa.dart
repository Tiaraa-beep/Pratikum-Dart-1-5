import 'monster_ubur_ubur.dart';
import 'flying_monster.dart';

// Pastikan MonsterUburUbur di filenya sendiri sudah 'extends Monster'
class MonsterUcoa extends MonsterUburUbur
    implements FlyingMonster, FlyingInTheSky {
  @override
  int height = 2000;

  @override
  String fly() {
    return 'Terbang-terbang melayang';
  }

  // Tambahkan override move jika MonsterUburUbur bersifat abstract
  @override
  String move() {
    return "Ucoa berenang dan melayang!";
  }
}

abstract class FlyingInTheSky {
  late int height;
}
