// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_gallery/gallery/app.dart' show GalleryApp;
import 'package:flutter_gallery/l10n/gallery_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('translateForLocale falls back to English and fills placeholders', () {
    expect(translateForLocale(const Locale('fr'), 'Studies'), 'Études');
    expect(translateForLocale(const Locale('en'), 'Studies'), 'Studies');
    expect(translateForLocale(const Locale('fr'), 'No translation for this'), 'No translation for this');
    expect(
      translateForLocale(const Locale('fr'), 'Item number {index}', <String, Object>{'index': 3}),
      'Élément numéro 3',
    );
  });

  testWidgets('Flutter Gallery is displayed in French', (WidgetTester tester) async {
    tester.platformDispatcher.localesTestValue = const <Locale>[Locale('fr', 'FR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const GalleryApp(testMode: true));
    await tester.pump();
    await tester.pump();

    expect(find.text('Études'), findsOneWidget);
    expect(find.text('Médias'), findsOneWidget);
    expect(find.byTooltip('Afficher ou masquer les options'), findsOneWidget);

    await tester.tap(find.text('Études'));
    await tester.pumpAndSettle();
    expect(find.text("Application d'achat simple"), findsOneWidget);
  });
}
