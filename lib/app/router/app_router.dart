import 'package:dance_app/app/router/app_routes.dart';
import 'package:dance_app/app/router/main_shell.dart';
import 'package:dance_app/core/widgets/placeholder_scrren.dart';
import 'package:dance_app/features/explorer/explore_screen.dart';
import 'package:dance_app/features/home/home.dart';
import 'package:dance_app/features/my_classes/presentation/my_classes_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      // El orden de las ramas debe coincidir con el de AppBottomNav.
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.explore,
              builder: (context, state) => const ExploreScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.myClasses,
              builder: (context, state) => const MyClassesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Perfil'),
            ),
          ],
        ),
      ],
    ),
  ],
);
