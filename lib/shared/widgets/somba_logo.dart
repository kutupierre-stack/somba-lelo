import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';

/// Logo « SL » + texte — identité mobile Somba Lelo (vert marque).
class SombaLogo extends StatelessWidget {
  const SombaLogo({
    super.key,
    this.size = 40,
    this.showTitle = true,
    this.titleSize = 22,
    this.onTap,
  });

  final double size;
  final bool showTitle;
  final double titleSize;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary600,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary600.withValues(alpha: 0.25),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'SL',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size * 0.45,
            ),
          ),
        ),
        if (showTitle) ...[
          const SizedBox(width: 8),
          Text(
            'Somba Lelo',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ],
    );

    if (onTap != null) {
      return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(8), child: content);
    }
    return GestureDetector(
      onTap: () => context.go('/'),
      child: content,
    );
  }
}
