import 'package:flutter/material.dart';
import 'screens/home_page.dart';

const Color colorDarkest = Color(0xFF202723);
const Color colorPrimary = Color(0xFF3a4741);
const Color colorAccent = Color(0xFF5c7470);
const Color colorLight = Color(0xFF8da0a4);
const Color colorLightest = Color(0xFFb0bfc2);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline M-Book',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: colorPrimary,
        useMaterial3: true,
        scaffoldBackgroundColor: colorLightest,
        colorScheme: const ColorScheme.light(
          primary: colorPrimary,
          secondary: colorAccent,
          background: colorLightest,
          surface: Colors.white, 
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onBackground: colorDarkest,
          onSurface: colorDarkest,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: colorDarkest,
          foregroundColor: Colors.white,
          elevation: 2,
        ),

        cardTheme: CardThemeData(
          elevation: 1,
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: Colors.white,
        ),

        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: colorAccent,
          foregroundColor: Colors.white,        ),

        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: colorDarkest),
          titleLarge: TextStyle(color: colorDarkest),
          headlineSmall: TextStyle(color: colorDarkest),
        ),

        primarySwatch: MaterialColor(
          colorPrimary.value,
          <int, Color>{
            50: colorPrimary.withOpacity(0.1),
            100: colorPrimary.withOpacity(0.2),
            200: colorPrimary.withOpacity(0.3),
            300: colorPrimary.withOpacity(0.4),
            400: colorPrimary.withOpacity(0.5),
            500: colorPrimary.withOpacity(0.6),
            600: colorPrimary.withOpacity(0.7),
            700: colorPrimary.withOpacity(0.8),
            800: colorPrimary.withOpacity(0.9),
            900: colorPrimary,
          },
        ),
      ),
      home: const HomePage(),
    );
  }
}
