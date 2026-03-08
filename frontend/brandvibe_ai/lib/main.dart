import 'package:flutter/material.dart';

import 'l10n/app_strings.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BrandVibeApp());
}

class BrandVibeApp extends StatefulWidget {
  const BrandVibeApp({super.key});

  @override
  State<BrandVibeApp> createState() => _BrandVibeAppState();
}

class _BrandVibeAppState extends State<BrandVibeApp> {
  final _languageNotifier = AppLanguageNotifier();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BrandVibe AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: HomeScreen(languageNotifier: _languageNotifier),
    );
  }
}
