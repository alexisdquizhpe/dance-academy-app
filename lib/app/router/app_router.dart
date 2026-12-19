import 'package:dance_app/app/router/app_routes.dart';
import 'package:dance_app/app/router/main_shell.dart';
import 'package:dance_app/core/widgets/placeholder_screen.dart';
import 'package:dance_app/features/auth/presentation/login_screen.dart';
import 'package:dance_app/features/courses/presentation/course_detail_screen.dart';
import 'package:dance_app/features/enrollment/presentation/enrollment_review_screen.dart';
import 'package:dance_app/features/explore/presentation/explore_screen.dart';
import 'package:dance_app/features/home/presentation/home_screen.dart';
import 'package:dance_app/features/my_classes/presentation/my_classes_screen.dart';
import 'package:dance_app/features/onboarding/presentation/splash_screen.dart';
import 'package:dance_app/features/onboarding/presentation/welcome_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Navegador raíz: las rutas que lo usan se dibujan por encima del shell,
/// es decir, sin la barra inferior.
final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => SplashScreen(
        hasSession: () async => false, //luego leer el token guardado
        onResolved: (hasSession) =>
            context.go(hasSession ? AppRoutes.home : AppRoutes.welcome),
      ),
    ),
    GoRoute(
      path: AppRoutes.welcome,
      // push (no go) para que el botón de volver del login regrese aquí.
      builder: (context, state) =>
          WelcomeScreen(onLogin: () => context.push(AppRoutes.login)),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) =>
          LoginScreen(onLoggedIn: (value) => context.go(AppRoutes.home)),
    ),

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
              routes: [
                GoRoute(
                  path: AppRoutes.courseDetailSegment,
                  // Sin barra inferior, como en el diseño.
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) =>
                      CourseDetailScreen(courseId: state.pathParameters['id']!),
                  routes: [
                    GoRoute(
                      path: AppRoutes.enrollmentSegment,
                      parentNavigatorKey: _rootNavigatorKey,
                      builder: (context, state) => EnrollmentReviewScreen(
                        courseId: state.pathParameters['id']!,
                        // TODO: ir al paso 2 de 2 cuando exista.
                        onConfirmed: (detail, seats) =>
                            context.go(AppRoutes.myClasses),
                      ),
                    ),
                  ],
                ),
              ],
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
