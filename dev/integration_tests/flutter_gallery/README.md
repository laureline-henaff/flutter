# Flutter gallery

An older copy of the Flutter gallery demo application used for integration testing.

For the current Flutter Gallery app sample, see this repo:
https://github.com/flutter/gallery

## Traduction française

La galerie est disponible en anglais et en français. La langue affichée
suit celle du système (ou du navigateur pour le web) : avec un système en
français, la galerie s'affiche en français ; sinon, elle reste en anglais.

### Fonctionnement

Contrairement à Stocks et image_list, la galerie n'utilise pas de fichiers
`.arb` : elle contient des centaines de textes répartis dans les démos. La
traduction repose donc sur une recherche par texte anglais :

* [`lib/l10n/gallery_localizations.dart`](lib/l10n/gallery_localizations.dart)
  définit les langues prises en charge et l'extension `context.tr(...)`.
  `context.tr('Cancel')` renvoie la traduction du texte dans la langue
  courante, ou le texte anglais s'il n'est pas traduit.
* [`lib/l10n/translations_fr.dart`](lib/l10n/translations_fr.dart) contient
  le dictionnaire français, dont les clés sont les textes anglais.

Les valeurs variables s'écrivent entre accolades dans le texte et sont
passées à part :

```dart
Text(context.tr('Item number {index}', <String, Object>{'index': index}))
```

Les titres des démos, les noms des catégories et les données (recettes,
produits, etc.) restent en anglais dans le code, car les tests les
recherchent par leur texte anglais : ils sont traduits au moment de
l'affichage. Les noms propres (lieux, personnes, couleurs « fantaisie »
de la démo Cupertino) ne sont pas traduits.

### Ajouter ou corriger une traduction

1. Envelopper le texte affiché avec `context.tr(...)` (importer
   `lib/l10n/gallery_localizations.dart` si besoin). Ne pas l'appeler dans
   `initState` : utiliser `build` ou `didChangeDependencies`.
2. Ajouter la paire `'texte anglais': 'texte français'` dans
   `translations_fr.dart`. La clé doit être identique au texte anglais,
   ponctuation comprise. Pour les espaces avant `?`, `!` et `:`, utiliser
   l'espace insécable ` `.
3. Vérifier avec `flutter analyze` (une clé en double est signalée) puis
   `flutter test` : [`test/french_locale_test.dart`](test/french_locale_test.dart)
   contrôle l'affichage en français.

Pour ajouter une autre langue, créer un dictionnaire sur le même modèle
(par exemple `translations_de.dart`), puis l'ajouter à
`kGallerySupportedLocales` et à la table des traductions dans
`gallery_localizations.dart`.

## Icon

Android launcher icons were generated using Android Asset Studio:
https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html#foreground.type=image&foreground.space.trim=1&foreground.space.pad=0.1&foreColor=607d8b%2C0&crop=0&backgroundShape=square&backColor=fafafa%2C100&effects=none

## Video demo

The video demo is not supported on iOS simulators.
