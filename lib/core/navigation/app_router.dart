import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_flutter_app/features/prompt/prompt_screen.dart';
import 'package:my_flutter_app/features/result/result_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        final shouldClear = state.uri.queryParameters['clear'] != null;
        final key = shouldClear ? ValueKey(DateTime.now().millisecondsSinceEpoch) : null;
        return PromptScreen(key: key, shouldClear: shouldClear);
      },
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) {
        final prompt = state.extra as String? ?? '';
        return ResultScreen(prompt: prompt);
      },
    ),
  ],
);

