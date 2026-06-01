import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/somba_app_bar.dart';

/// Placeholder — flux vidéos à brancher via l'API (équipe connexion).
class VideosPage extends StatelessWidget {
  const VideosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SombaAppBar(),
      body: const EmptyState(
        icon: Icons.play_circle_outline,
        title: 'Vidéos bientôt disponibles',
        subtitle:
            'Cette section sera connectée à l\'API par le chargé de connexion',
      ),
    );
  }
}
