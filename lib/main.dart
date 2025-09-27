import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_spref/App_theme.dart';
import 'package:theme_spref/home_page.dart';
import 'package:theme_spref/theme_provider.dart';

/// Run this file as your `lib/main.dart`
/// Add these to pubspec.yaml under dependencies:
///   provider: ^6.0.5
///   shared_preferences: ^2.2.3

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initThemeProvider(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // jab tak theme load ho rahi ho
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: CircularProgressIndicator(
                  color: Colors.deepPurpleAccent,
                ),
              ),
            ),
          );
        }
        final themeProvider = snapshot.data as ThemeProvider;
        return ChangeNotifierProvider.value(
          value: themeProvider,
          child: Consumer<ThemeProvider>(
            builder: (context, theme, _) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Theme Saver',
                themeMode: theme.themeMode,
                theme: lightThemedata,
                darkTheme: darkThemedata,
                home: const HomePage(),
              );
            },
          ),
        );
      },
    );
  }

  Future<ThemeProvider> _initThemeProvider() async {
    final provider = ThemeProvider();
    await provider.loadSavedTheme();
    return provider;
  }
}
