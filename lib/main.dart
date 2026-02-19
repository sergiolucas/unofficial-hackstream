import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/shorts_provider.dart';
import 'providers/browse_provider.dart';
import 'providers/search_provider.dart';
import 'router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ShortsProvider()),
        ChangeNotifierProvider(create: (_) => BrowseProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
      ],
      child: MaterialApp.router(
        title: 'HackStream',
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        theme: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(
            primary: const Color(0xFF00FF88),
            secondary: const Color(0xFF00FF88),
          ),
          scaffoldBackgroundColor: const Color(0xFF0D0D0D),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF111111),
            foregroundColor: Color(0xFF00FF88),
            elevation: 0,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Color(0xFF111111),
            selectedItemColor: Color(0xFF00FF88),
            unselectedItemColor: Color(0xFF666666),
          ),
          chipTheme: ChipThemeData(
            backgroundColor: const Color(0xFF1E1E1E),
            selectedColor: const Color(0xFF00FF88).withValues(alpha: 0.2),
            labelStyle: const TextStyle(color: Colors.white70),
          ),
        ),
      ),
    ),
  );
}
