import 'package:flutter/material.dart';

import '../../core/theme/reelplay_theme.dart';
import 'home_screen.dart';
import 'search_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _ArchiveTexture()),
            ),
          ),
          IndexedStack(
            index: _currentIndex,
            children: [
              HomeScreen(onSearchTap: () => setState(() => _currentIndex = 1)),
              const SearchScreen(),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: ReelPlayTheme.accentGold, width: 1.5),
              borderRadius: BorderRadius.circular(3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x99000000),
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: NavigationBar(
                height: 72,
                elevation: 0,
                backgroundColor: ReelPlayTheme.surface,
                indicatorColor: ReelPlayTheme.primaryRed.withValues(
                  alpha: 0.55,
                ),
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  final selected = states.contains(WidgetState.selected);
                  return TextStyle(
                    color: selected
                        ? ReelPlayTheme.accentGold
                        : ReelPlayTheme.textSecondary,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.w700,
                  );
                }),
                selectedIndex: _currentIndex,
                onDestinationSelected: (index) =>
                    setState(() => _currentIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.grid_view_rounded),
                    selectedIcon: Icon(
                      Icons.grid_view_rounded,
                      color: ReelPlayTheme.accentGold,
                    ),
                    label: 'Rental Desk',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.travel_explore_outlined),
                    selectedIcon: Icon(
                      Icons.travel_explore_rounded,
                      color: ReelPlayTheme.accentGold,
                    ),
                    label: 'Explore',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArchiveTexture extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = ReelPlayTheme.accentGold.withValues(alpha: 0.025)
      ..strokeWidth = 1;
    for (var y = 0.0; y < size.height; y += 7) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 2), line);
    }

    final speck = Paint()
      ..color = const Color(0x18E9DFC2)
      ..strokeWidth = 1;
    for (var y = 13.0; y < size.height; y += 29) {
      for (var x = 11.0; x < size.width; x += 37) {
        canvas.drawCircle(Offset(x + (y % 9), y), 0.55, speck);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
