import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:chronoapp/provider/time_provider.dart';
import 'package:chronoapp/provider/theme_provider.dart';
import 'package:chronoapp/widgets/animated_play_button.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final isDark = theme.isDark;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => theme.toggle(),
          child: Icon(
            isDark ? RemixIcons.sun_line : RemixIcons.moon_line,
            size: 30,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
        actions: [
          Consumer<TimerProvider>(
            builder: (context, timer, _) {
              if (timer.isIdle) return const SizedBox.shrink();
              return GestureDetector(
                onTap: () => timer.reset(),
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Icon(
                    RemixIcons.refresh_line,
                    size: 30,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Consumer<TimerProvider>(
                builder: (context, timer, _) => Text(
                  timer.formattedTime,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              const SizedBox(height: 90),
              Consumer<TimerProvider>(
                builder: (context, timer, _) => AnimatedPlayButton(
                  isRunning: timer.isRunning,
                  onTap: timer.toggle,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Consumer2<TimerProvider, ThemeProvider>(
        builder: (context, timer, theme, _) {
          final isDark = theme.isDark;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: timer.isRunning || timer.isPaused ? 100 : 90,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: timer.isRunning
                  ? (isDark ? const Color(0xFF1A3320) : const Color(0xFFE8F5E9))
                  : timer.isPaused
                  ? (isDark ? const Color(0xFF332A1A) : const Color(0xFFFFF3E0))
                  : (isDark ? Colors.black12 : Colors.grey.shade200),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    timer.formattedTime,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  Text(
                    timer.isRunning
                        ? 'En cours'
                        : timer.isPaused
                        ? 'En pause'
                        : 'Prêt',
                    style: TextStyle(
                      color: timer.isRunning
                          ? (isDark ? Colors.green : const Color(0xFF2E7D32))
                          : timer.isPaused
                          ? (isDark ? Colors.orange : const Color(0xFFEF6C00))
                          : (isDark ? Colors.grey : Colors.black54),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
