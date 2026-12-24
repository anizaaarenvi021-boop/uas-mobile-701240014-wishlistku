
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/wishlist_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WishlistProvider(),
      child: const WishListKuApp(),
    ),
  );
}

class WishListKuApp extends StatelessWidget {
  const WishListKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WishListKu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF66836F),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F4EC),
      ),
      home: const HomeScreen(),
    );
  }
}
