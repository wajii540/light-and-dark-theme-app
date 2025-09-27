import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_spref/class_info.dart';
import 'package:theme_spref/theme_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Light / Dark Mode Saver'),
        actions: [
          // Toggle button in the AppBar
          IconButton(
            tooltip: theme.isDark ? 'Switch to Light' : 'Switch to Dark',
            icon: Icon(theme.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => context.read<ThemeProvider>().toggleTheme(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Theme Mode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      value: theme.isDark,
                      onChanged: context.read<ThemeProvider>().setDark,
                    ),
                    const SizedBox(width: 8),
                    Text(theme.isDark ? 'Dark' : 'Light'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Info(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.read<ThemeProvider>().toggleTheme(),
        label: Text(theme.isDark ? 'Light Mode' : 'Dark Mode'),
        icon: Icon(theme.isDark ? Icons.light_mode : Icons.dark_mode),
      ),
    );
  }
}
