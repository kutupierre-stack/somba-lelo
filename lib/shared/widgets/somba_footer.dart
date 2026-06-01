import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import 'somba_logo.dart';

/// Pied de page aligné sur `Footer.js`.
class SombaFooter extends StatelessWidget {
  const SombaFooter({super.key, this.onScrollToProducts});

  final VoidCallback? onScrollToProducts;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.footerBg,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SombaLogo(size: 40, titleSize: 20),
          const SizedBox(height: 12),
          const Text(
            'Votre marketplace de confiance pour acheter et vendre facilement.',
            style: TextStyle(color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 24),
          const Text(
            'Liens rapides',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          _link(context, 'Accueil', () => context.go('/')),
          _link(context, 'Produits', onScrollToProducts),
          _link(context, 'Vidéos', () => context.go('/videos')),
          _link(context, 'Connexion', () => context.push('/auth')),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFF374151)),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '© ${DateTime.now().year} Somba Lelo. Tous droits réservés.',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _link(BuildContext context, String label, VoidCallback? onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        child: Text(
          label,
          style: const TextStyle(color: Color(0xFF9CA3AF)),
        ),
      ),
    );
  }
}
