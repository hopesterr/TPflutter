import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/clicker/ui/pages/settings_page.dart';
import '../features/clicker/ui/pages/game_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/game',
  routes: [
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
    GoRoute(
      path: '/game',
      name: 'game',
      builder: (context, state) => const GamePage(),
    ),
  ],
);
