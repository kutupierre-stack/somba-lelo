import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/cart/providers/cart_provider.dart';
import 'somba_logo.dart';

/// Barre supérieure calquée sur `Header.js` (version mobile).
class SombaAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const SombaAppBar({
    super.key,
    this.showBackButton = false,
    this.title,
  });

  final bool showBackButton;
  final String? title;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartItemCountProvider);
    final isAuth = ref.watch(isAuthenticatedProvider);

    return Material(
      elevation: 2,
      shadowColor: Colors.black26,
      color: AppColors.surface,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              if (showBackButton) ...[
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.pop(),
                ),
                if (title != null)
                  Expanded(
                    child: Text(
                      title!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                else
                  const Expanded(child: SombaLogo(size: 36, titleSize: 18)),
              ] else ...[
                const SombaLogo(size: 36, titleSize: 18),
                const Spacer(),
              ],
              IconButton(
                tooltip: 'Vidéos',
                icon: const Icon(Icons.videocam_outlined),
                color: AppColors.textPrimary,
                onPressed: () => context.go('/videos'),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    tooltip: 'Panier',
                    icon: const Icon(Icons.shopping_cart_outlined),
                    onPressed: () => context.go('/cart'),
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.primary600,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              IconButton(
                tooltip: isAuth ? 'Profil' : 'Connexion',
                icon: Icon(isAuth ? Icons.person : Icons.login),
                onPressed: () =>
                    context.go(isAuth ? '/profile' : '/auth'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
