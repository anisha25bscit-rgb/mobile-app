import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const DrilloraApp());
}

class DrilloraApp extends StatelessWidget {
  const DrilloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drillora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const Scaffold(
        body: Center(
          child: Text('Drillora'),
        ),
      ),
    );
  }
}
