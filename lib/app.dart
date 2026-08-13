import 'package:flutter/material.dart';
import 'services/routine_service.dart';
import 'screens/home_screen.dart';

class MovraApp extends StatefulWidget {
  const MovraApp({super.key});

  @override
  State<MovraApp> createState() => _MovraAppState();
}

class _MovraAppState extends State<MovraApp> {
  final RoutineService service = RoutineService();

  @override
  void initState() {
    super.initState();
    service.load();
  }

  @override
  void dispose() {
    service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: service,
      builder: (context, _) {
        if (!service.loaded) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              backgroundColor: Color(0xFFFFFBF7),
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Movra',
          themeMode: ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFFFFBF7),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF5B67F1),
              brightness: Brightness.light,
              secondary: const Color(0xFFFF7A59),
              tertiary: const Color(0xFF24B8A6),
              surface: Colors.white,
            ),
            textTheme: const TextTheme(
              headlineLarge: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: -1.4,
              ),
              headlineMedium: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
              titleLarge: TextStyle(fontWeight: FontWeight.w800),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          home: HomeScreen(service: service),
        );
      },
    );
  }
}
