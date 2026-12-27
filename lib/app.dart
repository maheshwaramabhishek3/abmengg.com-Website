import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'routing/app_router.dart';

class AbmApp extends StatefulWidget {
  const AbmApp({super.key, this.initialLocation = '/'});

  final String initialLocation;

  @override
  State<AbmApp> createState() => _AbmAppState();
}

class _AbmAppState extends State<AbmApp> {
  late GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(initialLocation: widget.initialLocation);
  }

  @override
  void didUpdateWidget(covariant AbmApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialLocation != widget.initialLocation) {
      _router.dispose();
      _router = createAppRouter(initialLocation: widget.initialLocation);
    }
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF001C38);
    return MaterialApp.router(
      title: 'Vishwakarma ABM Engineering Group',
      routerConfig: _router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: navy,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xD9001C38),
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      builder: (context, child) => Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/background/site-background.jpg',
            fit: BoxFit.cover,
          ),
          const ColoredBox(color: Color.fromRGBO(0, 0, 0, 0.68)),
          ?child,
        ],
      ),
    );
  }
}
