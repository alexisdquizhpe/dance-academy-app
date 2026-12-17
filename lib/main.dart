import 'package:dance_app/features/explorer/explore_screen.dart';
import 'package:dance_app/features/home/home.dart';
import 'package:dance_app/core/themes/app_theme.dart';
import 'package:dance_app/features/my_classes/presentation/my_classes_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Compás',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
      // home: ExploreScreen(),
      // home: MyClassesScreen(),
    );
  }
}
