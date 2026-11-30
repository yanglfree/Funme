import '../core/art/cartoon_animal.dart';
import 'gen/app_localizations.dart';

/// Localized display name for a cartoon animal illustration.
String animalLabel(AppLocalizations l10n, Animal animal) {
  return switch (animal) {
    Animal.elephant => l10n.animalElephant,
    Animal.lion => l10n.animalLion,
    Animal.tiger => l10n.animalTiger,
    Animal.leopard => l10n.animalLeopard,
    Animal.wolf => l10n.animalWolf,
    Animal.dog => l10n.animalDog,
    Animal.cat => l10n.animalCat,
    Animal.mouse => l10n.animalMouse,
    Animal.rabbit => l10n.animalRabbit,
    Animal.panda => l10n.animalPanda,
    Animal.frog => l10n.animalFrog,
    Animal.pig => l10n.animalPig,
    Animal.bear => l10n.animalBear,
    Animal.chick => l10n.animalChick,
    Animal.fox => l10n.animalFox,
    Animal.cow => l10n.animalCow,
    Animal.monkey => l10n.animalMonkey,
    Animal.koala => l10n.animalKoala,
    Animal.penguin => l10n.animalPenguin,
    Animal.owl => l10n.animalOwl,
    Animal.mole => l10n.animalMole,
  };
}
