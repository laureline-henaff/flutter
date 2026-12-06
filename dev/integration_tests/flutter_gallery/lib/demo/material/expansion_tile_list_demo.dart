// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

import '../../gallery/demo.dart';
import '../../l10n/gallery_localizations.dart';

class ExpansionTileListDemo extends StatelessWidget {
  const ExpansionTileListDemo({super.key});

  static const String routeName = '/material/expansion-tile-list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Expand/collapse list control')),
        actions: <Widget>[MaterialDemoDocumentationButton(routeName)],
      ),
      body: Scrollbar(
        child: ListView(
          primary: true,
          children: <Widget>[
            ListTile(title: Text(context.tr('Top'))),
            ExpansionTile(
              title: Text(context.tr('Sublist')),
              backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.025),
              children: <Widget>[
                ListTile(title: Text(context.tr('One'))),
                ListTile(title: Text(context.tr('Two'))),
                // https://en.wikipedia.org/wiki/Free_Four
                ListTile(title: Text(context.tr('Free'))),
                ListTile(title: Text(context.tr('Four'))),
              ],
            ),
            ListTile(title: Text(context.tr('Bottom'))),
          ],
        ),
      ),
    );
  }
}
