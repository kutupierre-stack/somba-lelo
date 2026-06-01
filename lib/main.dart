import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/network/api_client.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ProviderScope(
      overrides: [
        apiClientProvider.overrideWith((ref) {
          final client = ApiClient(
            onUnauthorized: () {
              ref.read(authTokenProvider.notifier).clear();
            },
          );
          client.setTokenGetter(() => ref.read(authTokenProvider));
          return client;
        }),
      ],
      child: const SombaLeloApp(),
    ),
  );
}
