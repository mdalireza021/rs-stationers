import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  runApp(
    // Riverpod retries failed providers by default. It is turned off so errors
    // reach the UI at once and the user decides when to retry.
    ProviderScope(retry: (_, _) => null, child: const App()),
  );
}
