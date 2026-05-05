import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_2/providers/theme_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);

    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        brightness: theme ? Brightness.dark : Brightness.light,
      ),
      home: Scaffold(
        body: Column(
          children: [
            theme ? Text("modo Oscuro") : Text("Modo Claro"),
            IconButton.filled(
              onPressed: () {
                ref.read(themeProvider.notifier).toggleTheme();
                
              },
              icon: Icon(Icons.raw_on_outlined),
            ),
          ],
        ),
      ),
    );
  }
}

