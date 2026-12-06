// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/widgets.dart';

import 'translations_fr.dart';

/// The locales the gallery is translated into.
///
/// English is the source language: every text in the gallery is written in
/// English and doubles as the lookup key of its translations.
const List<Locale> kGallerySupportedLocales = <Locale>[
  Locale('en'),
  Locale('fr'),
];

const Map<String, Map<String, String>> _kTranslations = <String, Map<String, String>>{
  'fr': kFrenchTranslations,
};

/// Translates [text], an English text of the gallery, into the language of
/// the [Localizations] above [context].
///
/// Placeholders written as `{name}` in [text] are replaced with the values of
/// [args], after translation. A text without a translation is shown in
/// English.
String translate(BuildContext context, String text, [Map<String, Object?> args = const <String, Object?>{}]) {
  final Locale? locale = Localizations.maybeLocaleOf(context);
  return translateForLocale(locale, text, args);
}

/// Same as [translate], for code that knows the locale but has no
/// [BuildContext].
String translateForLocale(Locale? locale, String text, [Map<String, Object?> args = const <String, Object?>{}]) {
  String result = _kTranslations[locale?.languageCode]?[text] ?? text;
  args.forEach((String name, Object? value) {
    result = result.replaceAll('{$name}', '$value');
  });
  return result;
}

extension GalleryTranslation on BuildContext {
  /// Shorthand for [translate].
  String tr(String text, [Map<String, Object?> args = const <String, Object?>{}]) => translate(this, text, args);
}
