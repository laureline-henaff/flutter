// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

import '../../gallery/demo.dart';
import '../../l10n/gallery_localizations.dart';

class MenuDemo extends StatefulWidget {
  const MenuDemo({ super.key });

  static const String routeName = '/material/menu';

  @override
  MenuDemoState createState() => MenuDemoState();
}

class MenuDemoState extends State<MenuDemo> {

  final String _simpleValue1 = 'Menu item value one';
  final String _simpleValue2 = 'Menu item value two';
  final String _simpleValue3 = 'Menu item value three';
  String? _simpleValue;

  final String _checkedValue1 = 'One';
  final String _checkedValue2 = 'Two';
  final String _checkedValue3 = 'Free';
  final String _checkedValue4 = 'Four';
  late List<String> _checkedValues;

  @override
  void initState() {
    super.initState();
    _simpleValue = _simpleValue2;
    _checkedValues = <String>[_checkedValue3];
  }

  void showInSnackBar(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
     content: Text(value),
    ));
  }

  void showMenuSelection(String value) {
    if (<String>[_simpleValue1, _simpleValue2, _simpleValue3].contains(value)) {
      setState(() => _simpleValue = value);
    }
    showInSnackBar(context.tr('You selected: {value}', <String, Object>{'value': context.tr(value)}));
  }

  void showCheckedMenuSelections(String value) {
    if (_checkedValues.contains(value)) {
      _checkedValues.remove(value);
    } else {
      _checkedValues.add(value);
    }

    showInSnackBar(context.tr('Checked {values}', <String, Object>{
      'values': '[${_checkedValues.map(context.tr).join(', ')}]',
    }));
  }

  bool isChecked(String value) => _checkedValues.contains(value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Menus')),
        actions: <Widget>[
          MaterialDemoDocumentationButton(MenuDemo.routeName),
          PopupMenuButton<String>(
            onSelected: showMenuSelection,
            itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
              PopupMenuItem<String>(
                value: 'Toolbar menu',
                child: Text(context.tr('Toolbar menu')),
              ),
              PopupMenuItem<String>(
                value: 'Right here',
                child: Text(context.tr('Right here')),
              ),
              PopupMenuItem<String>(
                value: 'Hooray!',
                child: Text(context.tr('Hooray!')),
              ),
            ],
          ),
        ],
      ),
      body: ListTileTheme(
        iconColor: Theme.of(context).brightness == Brightness.light
            ? Colors.grey[600]
            : Colors.grey[500],
        child: ListView(
          padding: kMaterialListPadding,
          children: <Widget>[
            // Pressing the PopupMenuButton on the right of this item shows
            // a simple menu with one disabled item. Typically the contents
            // of this "contextual menu" would reflect the app's state.
            ListTile(
              title: Text(context.tr('An item with a context menu button')),
              trailing: PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                onSelected: showMenuSelection,
                itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
                  PopupMenuItem<String>(
                    value: _simpleValue1,
                    child: Text(context.tr('Context menu item one')),
                  ),
                  PopupMenuItem<String>(
                    enabled: false,
                    child: Text(context.tr('A disabled menu item')),
                  ),
                  PopupMenuItem<String>(
                    value: _simpleValue3,
                    child: Text(context.tr('Context menu item three')),
                  ),
                ],
              ),
            ),
            // Pressing the PopupMenuButton on the right of this item shows
            // a menu whose items have text labels and icons and a divider
            // That separates the first three items from the last one.
            ListTile(
              title: Text(context.tr('An item with a sectioned menu')),
              trailing: PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                onSelected: showMenuSelection,
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'Preview',
                    child: ListTile(
                      leading: const Icon(Icons.visibility),
                      title: Text(context.tr('Preview')),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'Share',
                    child: ListTile(
                      leading: const Icon(Icons.person_add),
                      title: Text(context.tr('Share')),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'Get Link',
                    child: ListTile(
                      leading: const Icon(Icons.link),
                      title: Text(context.tr('Get link')),
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem<String>(
                    value: 'Remove',
                    child: ListTile(
                      leading: const Icon(Icons.delete),
                      title: Text(context.tr('Remove')),
                    ),
                  ),
                ],
              ),
            ),
            // This entire list item is a PopupMenuButton. Tapping anywhere shows
            // a menu whose current value is highlighted and aligned over the
            // list item's center line.
            PopupMenuButton<String>(
              padding: EdgeInsets.zero,
              initialValue: _simpleValue,
              onSelected: showMenuSelection,
              child: ListTile(
                title: Text(context.tr('An item with a simple menu')),
                subtitle: Text(context.tr(_simpleValue!)),
              ),
              itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
                PopupMenuItem<String>(
                  value: _simpleValue1,
                  child: Text(context.tr(_simpleValue1)),
                ),
                PopupMenuItem<String>(
                  value: _simpleValue2,
                  child: Text(context.tr(_simpleValue2)),
                ),
                PopupMenuItem<String>(
                  value: _simpleValue3,
                  child: Text(context.tr(_simpleValue3)),
                ),
              ],
            ),
            // Pressing the PopupMenuButton on the right of this item shows a menu
            // whose items have checked icons that reflect this app's state.
            ListTile(
              title: Text(context.tr('An item with a checklist menu')),
              trailing: PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                onSelected: showCheckedMenuSelections,
                itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
                  CheckedPopupMenuItem<String>(
                    value: _checkedValue1,
                    checked: isChecked(_checkedValue1),
                    child: Text(context.tr(_checkedValue1)),
                  ),
                  CheckedPopupMenuItem<String>(
                    value: _checkedValue2,
                    enabled: false,
                    checked: isChecked(_checkedValue2),
                    child: Text(context.tr(_checkedValue2)),
                  ),
                  CheckedPopupMenuItem<String>(
                    value: _checkedValue3,
                    checked: isChecked(_checkedValue3),
                    child: Text(context.tr(_checkedValue3)),
                  ),
                  CheckedPopupMenuItem<String>(
                    value: _checkedValue4,
                    checked: isChecked(_checkedValue4),
                    child: Text(context.tr(_checkedValue4)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
