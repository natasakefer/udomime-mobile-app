import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import 'home_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});
  static const routeName = '/';
  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _selectedIndex = 0;
  final _pages = const [
    HomeScreen(),
    _PlaceholderPage(
      title: 'Mapa',
      icon: Icons.map_outlined,
      message: 'Mapa oglasa.',
    ),
    _PlaceholderPage(
      title: 'Novi oglas',
      icon: Icons.add_circle_outline,
      message: 'Dodavanje oglasa.',
    ),
    _PlaceholderPage(
      title: 'Poruke',
      icon: Icons.chat_bubble_outline,
      message: 'Poruke',
    ),
    _PlaceholderPage(
      title: 'Profil',
      icon: Icons.person_outline,
      message: 'Prijavite se da biste pristupili svom profilu.',
    ),
  ];

  void _select(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: _selectedIndex, children: _pages),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.cardWhite,
              border: Border(
                top: BorderSide(color: AppColors.ink, width: 2.5),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: _NavItem(
                      icon: Icons.home_outlined,
                      label: 'Početna',
                      selected: _selectedIndex == 0,
                      onTap: () => _select(0),
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: Icons.map_outlined,
                      label: 'Mapa',
                      selected: _selectedIndex == 1,
                      onTap: () => _select(1),
                    ),
                  ),
                  _CenterAddButton(
                    selected: _selectedIndex == 2,
                    onTap: () => _select(2),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: Icons.chat_bubble_outline,
                      label: 'Poruke',
                      selected: _selectedIndex == 3,
                      onTap: () => _select(3),
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: Icons.person_outline,
                      label: 'Profil',
                      selected: _selectedIndex == 4,
                      onTap: () => _select(4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _CenterAddButton extends StatelessWidget {
  const _CenterAddButton({required this.selected, required this.onTap});
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Material(
          color: selected ? AppColors.forestGreen : AppColors.orangeAccent,
          shape: CircleBorder(
            side: const BorderSide(color: AppColors.ink, width: 2.2),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                Icons.add,
                size: 26,
                color: Colors.white,
              ),
            ),
          ),
        ),
      );
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected ? AppColors.primaryGreen : AppColors.inkMuted,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? AppColors.primaryGreen : AppColors.inkMuted,
              ),
            ),
          ],
        ),
      );
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.message,
  });
  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 64, color: AppColors.primaryGreen),
                const SizedBox(height: 18),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.inkMuted, fontSize: 16),
                ),
                if (title == 'Profil') ...[
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: const Text('Prijavi se'),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
}
