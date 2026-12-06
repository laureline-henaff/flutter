# Image List

An example that sets up a local HTTP server for serving one
image then creates a single flutter widget with five copies of requested
image and prints how long the loading took.

This is used in [$FH/flutter/devicelab/bin/tasks/image_list_reported_duration.dart] test.

## Traduction française

L'application est disponible en anglais et en français. La langue affichée
suit celle du système (ou du navigateur pour le web) : avec un système en
français, l'application s'affiche en français ; sinon, elle reste en
anglais.

La traduction utilise l'outil `gen-l10n` de Flutter, configuré dans
[`l10n.yaml`](l10n.yaml) :

* [`lib/l10n/image_list_en.arb`](lib/l10n/image_list_en.arb) : textes
  anglais, qui servent de modèle ;
* [`lib/l10n/image_list_fr.arb`](lib/l10n/image_list_fr.arb) : textes
  français ;
* `lib/l10n/image_list_strings*.dart` : classes générées
  (`ImageListStrings`), à ne pas modifier à la main.

Pour modifier un texte ou ajouter une langue :

1. Modifier les fichiers `.arb` (pour une nouvelle langue, créer par exemple
   `image_list_de.arb` avec les mêmes clés que `image_list_en.arb`).
2. Régénérer les fichiers depuis le dossier de l'application :
   `flutter gen-l10n`.
3. Vérifier avec `flutter analyze`.
