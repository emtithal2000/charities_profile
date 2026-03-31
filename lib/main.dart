import 'package:charities_profile/glass_login_designs_page.dart';
import 'package:charities_profile/login.dart';
import 'package:charities_profile/provider/provider.dart';
import 'package:charities_profile/provider/sign_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CharityProvider()),
        ChangeNotifierProvider(create: (context) => CharityDetailsProvider()),
        ChangeNotifierProvider(create: (context) => SignProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
        ],
      ),
      title: 'Charities Profile',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
    );
  }
}
