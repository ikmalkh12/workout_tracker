import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'models/exercise.dart';
import 'models/workout_session.dart';
import 'models/set_detail.dart';
import 'models/user_profile.dart'; 
import 'providers/workout_provider.dart';
import 'providers/auth_provider.dart'; 
import 'pages/dashboard_page.dart';
import 'pages/history_page.dart';
import 'pages/progress_page.dart';
import 'pages/login_page.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  
  Hive.registerAdapter(SetDetailAdapter());
  Hive.registerAdapter(ExerciseAdapter());
  Hive.registerAdapter(WorkoutSessionAdapter());
  Hive.registerAdapter(UserProfileAdapter()); 

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()), 
        ChangeNotifierProvider(create: (_) => WorkoutProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>( 
      builder: (context, authProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Workout Tracker',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFBB86FC),
              brightness: authProvider.isDarkMode ? Brightness.dark : Brightness.light, 
              primary: const Color(0xFFBB86FC),
              secondary: const Color(0xFF03DAC6),
              surface: authProvider.isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F5), 
              onSurface: authProvider.isDarkMode ? Colors.white : Colors.black87,
            ),
            useMaterial3: true,
            fontFamily: 'Roboto',
          ),
          home: const FutureBuilderHome(),
        );
      }
    );
  }
}

class FutureBuilderHome extends StatefulWidget {
  const FutureBuilderHome({super.key});

  @override
  State<FutureBuilderHome> createState() => _FutureBuilderHomeState();
}

class _FutureBuilderHomeState extends State<FutureBuilderHome> with SingleTickerProviderStateMixin {
  late Future<void> _initFuture;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Animasi Detak Jantung untuk Splash Screen
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.1).animate(CurvedAnimation(parent: _animController, curve: Curves.easeInOut));

    _initFuture = Future.wait([
      context.read<AuthProvider>().initHive(),
      context.read<WorkoutProvider>().initHive(),
      // Tambahan delay buatan (opsional) agar Splash Screen sempat terlihat estetik
      Future.delayed(const Duration(seconds: 2)),
    ]);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initFuture,
      builder: (context, snapshot) {
        // SPLASH SCREEN ESTETIK
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: const Color(0xFF121212),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: const Icon(Icons.fitness_center, size: 80, color: Color(0xFFBB86FC)),
                  ),
                  const SizedBox(height: 24),
                  const Text('Workout Tracker', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2)),
                ],
              ),
            ),
          );
        }
        
        if (snapshot.hasError) {
          return Scaffold(body: Center(child: Text('Error:\n${snapshot.error}', style: const TextStyle(color: Colors.red))));
        }
        
        return Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            return authProvider.isAuthenticated ? const MainNavigation() : const LoginPage();
          },
        );
      },
    );
  }
}

// ... (Sisa kode MainNavigation ke bawah tetap sama, biarkan utuh)
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const HistoryPage(),
    const ProgressPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.2), 
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined, color: colorScheme.onSurface.withValues(alpha: 0.7)), selectedIcon: Icon(Icons.home, color: colorScheme.primary), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.history, color: colorScheme.onSurface.withValues(alpha: 0.7)), selectedIcon: Icon(Icons.history, color: colorScheme.primary), label: 'Riwayat'),
          NavigationDestination(icon: Icon(Icons.insights_outlined, color: colorScheme.onSurface.withValues(alpha: 0.7)), selectedIcon: Icon(Icons.insights, color: colorScheme.primary), label: 'Progres'),
        ],
      ),
    );
  }
}