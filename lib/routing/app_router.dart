import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/site_pages.dart';
import '../ui/features/site_page/site_page.dart';

GoRouter createAppRouter({String initialLocation = '/'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      for (final page in sitePages)
        GoRoute(
          path: page.path,
          builder: (context, state) => SitePage(info: page),
        ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(child: Text(state.error?.toString() ?? 'Unknown route')),
    ),
  );
}
