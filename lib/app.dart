import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/splash_screen_page.dart';
import 'package:wait_wise/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const SplashScreenPage(),
    );
  }
}
