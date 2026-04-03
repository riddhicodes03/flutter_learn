import 'package:flutter/material.dart';
import 'package:flutter_provider/theme_data_provider.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Consumer<ThemeDataProvider>(
        builder: (ctx, provider, _) {
          return SwitchListTile.adaptive(
            value: provider.getTheme,
            title: Text('Dark Mode'),
            onChanged: (value) {
              provider.updateTheme(value: value);
            },
          );
        },
      ),
    );
  }
}
