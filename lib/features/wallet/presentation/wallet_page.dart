import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/somba_app_bar.dart';

/// Placeholder — wallet à brancher via l'API.
class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SombaAppBar(showBackButton: true, title: 'Portefeuille'),
      body: const EmptyState(
        icon: Icons.account_balance_wallet_outlined,
        title: 'Portefeuille',
        subtitle: 'CDF / USD — en attente de l\'endpoint API /wallet',
      ),
    );
  }
}
