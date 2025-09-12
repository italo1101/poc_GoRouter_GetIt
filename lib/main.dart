import 'package:flutter/material.dart';
import 'package:flutter_api_demo/app.dart';
import 'package:flutter_api_demo/providers.dart';
import 'package:provider/provider.dart';
import 'package:app_links/app_links.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupProviders();

  final appLinks = AppLinks();

  appLinks.uriLinkStream.listen((Uri uri) {
    navigatorKey.currentState?.context.go(uri.path);
  });

  final initialUri = await appLinks.getInitialLink();
  if (initialUri != null) {
    navigatorKey.currentState?.context.go(initialUri.path);
  }

  runApp(
    MultiProvider(
      providers: providers,
      child: const App(),
    ),
  );
}