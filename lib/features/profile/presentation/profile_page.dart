import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/somba_app_bar.dart';
import '../../auth/providers/auth_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final isAuth = user != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SombaAppBar(),
      body: ListView(
        children: [
          if (isAuth)
            UserAccountsDrawerHeader(
              accountName: Text(user.displayName ?? 'Utilisateur'),
              accountEmail: Text(user.email),
              currentAccountPicture: CircleAvatar(
                child: Text(
                  (user.displayName ?? user.email).substring(0, 1).toUpperCase(),
                ),
              ),
            )
          else
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Connectez-vous pour accéder à votre profil'),
            ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text('Mes commandes'),
            onTap: isAuth
                ? () => context.push('/orders')
                : () => context.push('/auth'),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Portefeuille'),
            onTap: isAuth
                ? () => context.push('/wallet')
                : () => context.push('/auth'),
          ),
          if (AppConfig.useMockRepositories)
            const ListTile(
              leading: Icon(Icons.science_outlined),
              title: Text('Mode démo actif'),
              subtitle: Text('Données fictives — API non branchée'),
            ),
          const Divider(),
          if (isAuth)
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Déconnexion'),
              onTap: () async {
                await ref.read(currentUserProvider.notifier).signOut();
                if (context.mounted) context.go('/');
              },
            )
          else
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Connexion / Inscription'),
              onTap: () => context.push('/auth'),
            ),
        ],
      ),
    );
  }
}
