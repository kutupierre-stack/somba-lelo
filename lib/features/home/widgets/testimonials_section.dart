import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  static const _items = [
    (
      name: 'Kutu Pierre',
      role: 'Acheteur',
      text:
          'J\'ai acheté plusieurs produits sur Somba Lelo et je suis très satisfait. Les transactions sont sécurisées et les vendeurs sont fiables.',
      color: AppColors.primary600,
    ),
    (
      name: 'Precieux Kabamba',
      role: 'Vendeur',
      text:
          'Plateforme excellente pour vendre mes produits. Le processus est simple et j\'ai pu trouver de nombreux clients rapidement.',
      color: AppColors.accent600,
    ),
    (
      name: 'Gerard Mwamba',
      role: 'Acheteur',
      text:
          'Service client réactif et paiement sécurisé. Je recommande vivement Somba Lelo pour tous vos achats en ligne.',
      color: AppColors.primary600,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          const Text(
            'Avis et commentaires',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Ce que nos utilisateurs disent de nous',
            style: TextStyle(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ..._items.map((t) => _card(t)),
        ],
      ),
    );
  }

  Widget _card(({String name, String role, String text, Color color}) t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: t.color,
                child: Text(
                  t.name.substring(0, 1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(t.role, style: const TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(
              5,
              (_) => const Icon(Icons.star, color: AppColors.accent500, size: 18),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '"${t.text}"',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
