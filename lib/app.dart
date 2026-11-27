import 'package:flutter/material.dart';

import 'ui/shell/app_shell.dart';

class LapakKampusApp extends StatelessWidget {
  const LapakKampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LapakKampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const AppShell(),
    );
  }
}