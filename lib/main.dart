import 'package:dance_app/app/router/app_router.dart';
import 'package:dance_app/core/themes/app_theme.dart';
import 'package:dance_app/features/auth/domain/data/mock_auth_repository.dart';
import 'package:dance_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AuthRepository>(
      create: (_) => MockAuthRepository(),
      child: MaterialApp.router(
        title: 'Compás',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}
