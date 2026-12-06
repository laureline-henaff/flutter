# Stocks

Demo app for the Material Design widgets and other features provided by Flutter.

## Building

You can follow these instructions to build the stocks app
and install it onto your device.

### Prerequisites

If you are new to Flutter, please first follow
the [Flutter Setup](https://flutter.dev/setup/) guide.

### Building and installing the stocks demo app

* `cd $FLUTTER_ROOT/examples/stocks`
* `flutter pub get`
* `flutter run --release`

The `flutter run --release` command both builds and installs the Flutter app.

## Internationalization

This app has been internationalized (just enough to show how it's
done). It's an example of how one can do so with the gen_l10n tool.

See [regenerate.md](lib/i18n/regenerate.md) for an explanation for how
the tool is used to generate localizations for this app.

## Traduction française

L'application est disponible en anglais, en espagnol et en français.
La langue affichée suit celle du système (ou du navigateur pour le web) :
avec un système en français, l'application s'affiche en français ; dans
toute autre langue non prise en charge, elle reste en anglais.

Les textes français se trouvent dans
[`lib/i18n/stocks_fr.arb`](lib/i18n/stocks_fr.arb). Le fichier
`lib/i18n/stock_strings_fr.dart` est généré à partir de ce fichier : il ne
faut pas le modifier à la main.

Pour modifier une traduction :

1. Modifier la valeur voulue dans `stocks_fr.arb` (la clé doit exister dans
   `stocks_en.arb`, qui sert de modèle).
2. Régénérer les fichiers depuis le dossier de l'application :
   `flutter gen-l10n`.
3. Vérifier avec `flutter test` : le test `French locale` de
   [`test/locale_test.dart`](test/locale_test.dart) contrôle l'affichage en
   français.

Le fichier espagnol `stocks_es.arb` ne traduit qu'une partie des textes :
les textes manquants s'affichent en anglais.

## Icon

The icon was created using Android Asset Studio:
https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html#foreground.type=image&foreground.space.trim=0&foreground.space.pad=0&foreColor=607d8b%2C0&crop=0&backgroundShape=square&backColor=fff%2C100&effects=none

From this clipart:
https://openclipart.org/detail/30403/tango-go-up
Which is in the public domain.
