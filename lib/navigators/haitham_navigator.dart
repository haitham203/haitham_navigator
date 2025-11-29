import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/settings_screen.dart';

enum HaithamDestination { home, settings }

class HaithamNavigator extends StatefulWidget {
  const HaithamNavigator({super.key});

  @override
  State<HaithamNavigator> createState() => _HaithamNavigatorState();
}

class _HaithamNavigatorState extends State<HaithamNavigator> {
  HaithamDestination _current = HaithamDestination.home;

  void _goTo(HaithamDestination destination) {
    setState(() => _current = destination);
  }

  @override
  Widget build(BuildContext context) {
    final Widget content = switch (_current) {
      HaithamDestination.home => const HomeScreen(),
      HaithamDestination.settings => const SettingsScreen(),
    };

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            const _HaithamHeader(),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: content,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _HaithamNavButton(
                      label: 'Homepage',
                      icon: Icons.home,
                      isSelected: _current == HaithamDestination.home,
                      onTap: () => _goTo(HaithamDestination.home),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _HaithamNavButton(
                      label: 'Settings',
                      icon: Icons.settings,
                      isSelected: _current == HaithamDestination.settings,
                      onTap: () => _goTo(HaithamDestination.settings),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HaithamHeader extends StatelessWidget {
  const _HaithamHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        'haitham navigator',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
      ),
    );
  }
}

class _HaithamNavButton extends StatelessWidget {
  const _HaithamNavButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Color background =
        isSelected ? colors.primary : colors.surfaceVariant;
    final Color foreground =
        isSelected ? colors.onPrimary : colors.onSurfaceVariant;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: foreground),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

