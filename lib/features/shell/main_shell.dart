import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../cart/providers/cart_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Navigation secondaire — complète le header web sur mobile.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  int _index(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    if (path.startsWith('/videos')) return 1;
    if (path.startsWith('/cart')) return 2;
    if (path.startsWith('/profile')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Consumer(
        builder: (context, ref, _) {
          final cartCount = ref.watch(cartItemCountProvider);
          return NavigationBar(
            height: 64,
            backgroundColor: AppColors.surface,
            indicatorColor: AppColors.primary50,
            selectedIndex: _index(context),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            onDestinationSelected: (i) {
              switch (i) {
                case 0:
                  context.go('/');
                case 1:
                  context.go('/videos');
                case 2:
                  context.go('/cart');
                case 3:
                  context.go('/profile');
              }
            },
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: AppColors.primary600),
                label: 'Accueil',
              ),
              const NavigationDestination(
                icon: Icon(Icons.videocam_outlined),
                selectedIcon:
                    Icon(Icons.videocam, color: AppColors.primary600),
                label: 'Vidéos',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: cartCount > 0,
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: cartCount > 0,
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart, color: AppColors.primary600),
                ),
                label: 'Panier',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person, color: AppColors.primary600),
                label: 'Profil',
              ),
            ],
          );
        },
      ),
    );
  }
}
