import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/views/portfolio/portfolio_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

/// Every section has its own URL, but all of them build the same page.
/// The shared page key keeps one `PortfolioPage` state alive across route
/// changes, so changing the URL scrolls instead of rebuilding.
const ValueKey<String> _portfolioPageKey = ValueKey('portfolio');

final GoRouter appRouter = GoRouter(
  debugLogDiagnostics: kDebugMode,
  redirect: (context, state) {
    final known = PortfolioSection.fromPath(state.uri.path) != null;
    return known ? null : PortfolioSection.home.path;
  },
  routes: [
    for (final section in PortfolioSection.values)
      GoRoute(
        path: section.path,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: _portfolioPageKey,
          child: PortfolioPage(section: section),
        ),
      ),
  ],
);
