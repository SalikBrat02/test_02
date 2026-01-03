import 'game_character.dart';
import 'super_ability.dart';
import 'boss.dart';
import 'rpg_game.dart';

abstract class Hero extends GameCharacter {
  SuperAbility ability;

  Hero(super.health, super.damage, super.name, this.ability);

  void attack(Boss boss) {
    boss.health -= damage;
  }

  void applySuperPower(Boss boss, List<Hero> heroes);
}

class Warrior extends Hero {
  Warrior(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.criticalDamage);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    int coeff = RpgGame.random.nextInt(3) + 2; // 2,3,4
    int criticalDamage = damage * coeff;
    boss.health -= criticalDamage;
    print('$name hits critically for $criticalDamage');
  }
}

class Magic extends Hero {
  Magic(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.boosting);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    // TODO: implement boosting
  }
}

class Medic extends Hero {
  int healingPoints;

  Medic(int health, int damage, String name, this.healingPoints)
    : super(health, damage, name, SuperAbility.healing);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    for (var hero in heroes) {
      if (hero.isAlive() && hero != this) {
        hero.health += healingPoints;
      }
    }
  }
}

class Berserk extends Hero {
  int blockedDamage = 0;
  Berserk(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.blockRevert);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    boss.health -= blockedDamage;
    print('$name reverted $blockedDamage damage back to Boss');
  }
}

class Gambler extends Hero {
  Gambler(int health, int damage, String name ):super(health, damage, name, SuperAbility.diceGame);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    int die_1 = RpgGame.random.nextInt(6)+1;
    int die_2 = RpgGame.random.nextInt(6)+1;
    if (die_1 == die_2){
      int goodDamage = die_2 * die_1;
      boss.health -= goodDamage;
      print('Myshkin is lucky and ${boss.name} gets $goodDamage of damage.');
    }  else {
  int newDamage = die_1 + die_2;

  List<Hero> teammates =
      heroes.where((hero) => hero != this && hero.health > 0).toList();

  if (teammates.isNotEmpty) {
    Hero chosen =
        teammates[RpgGame.random.nextInt(teammates.length)];
    chosen.health -= newDamage;
    print('Myshkin is not lucky so ${chosen.name} gets $newDamage of damage.');
  
  }
}}}