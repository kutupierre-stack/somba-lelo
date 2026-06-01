import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class SecuritySection extends StatelessWidget {
  const SecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.heroGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          const Text(
            'Sécurité & Confiance',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Chez Somba Lelo, votre sécurité est notre priorité. Nous mettons en place tous les moyens nécessaires pour garantir des transactions sûres et transparentes.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 24),
          _feature(Icons.lock_outline, 'Paiement sécurisé',
              'Transactions sécurisées via QR code ou système d\'escrow.'),
          _feature(Icons.local_shipping_outlined, 'Livraison garantie',
              'Suivi en temps réel avec garantie de livraison.'),
          _feature(Icons.support_agent_outlined, 'Assistance 24h/24',
              'Équipe de support disponible 7j/7.'),
          _feature(Icons.verified_user_outlined, 'Vérification des vendeurs',
              'Vendeurs vérifiés pour garantir la qualité.'),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary100, width: 2),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('100%', 'Sécurisé', AppColors.primary600),
                _stat('24/7', 'Support', AppColors.accent600),
                _stat('1000+', 'Utilisateurs', AppColors.primary600),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _feature(IconData icon, String title, String desc) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: AppColors.primary600),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _stat extends StatelessWidget {
  const _stat(this.value, this.label, this.color);
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
      ],
    );
  }
}
