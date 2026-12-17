// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'all_icons_page.dart';

void main() {
  runApp(const IslamicIconsExampleApp());
}

class IslamicIconsExampleApp extends StatefulWidget {
  const IslamicIconsExampleApp({super.key});

  @override
  State<IslamicIconsExampleApp> createState() => _IslamicIconsExampleAppState();
}

class _IslamicIconsExampleAppState extends State<IslamicIconsExampleApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF0B5D3F);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Islamic Icons',
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      home: AllIconsPage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
