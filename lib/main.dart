import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/contacts_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContactsProvider(),
      child: const RouteContactsApp(),
    ),
  );
}

class RouteContactsApp extends StatelessWidget {
  const RouteContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Route Contacts',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.darkBlue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
