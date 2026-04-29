import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const Conecta2App());
}

class Conecta2App extends StatelessWidget {
  const Conecta2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Conecta2',
      theme: AppTheme.theme,
      home: const LoginScreen(), // Iniciamos en la pantalla de bienvenida
    );
  }
}