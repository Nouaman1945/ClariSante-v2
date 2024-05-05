import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_state.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildDropdown(appState, 'Language Preference', appState.appLocale.languageCode, ['en', 'fr', 'es', 'de'], (value) => appState.setAppLocale(Locale(value))),
            SizedBox(height: 20),
            buildSwitch(appState, 'Theme', 'Dark Theme', appState.themeData == ThemeData.dark(), (value) => appState.setThemeData(value ? ThemeData.dark() : ThemeData.light())),
          ],
        ),
      ),
    );
  }

  DropdownButton<String> buildDropdown(AppState appState, String title, String value, List<String> items, Function(String) onChanged) {
    return DropdownButton<String>(
      value: value,
      onChanged: (String? newValue) => onChanged(newValue!),
      items: items.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }

  SwitchListTile buildSwitch(AppState appState, String title, String subtitle, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
    );
  }
}