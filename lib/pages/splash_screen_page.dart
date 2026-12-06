import 'package:material_ui/material_ui.dart';

class SplashScreenPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/waitwise_logo.png",
                width: 60,
                height: 60,
                fit: BoxFit.contain,
              ),

              const SizedBox(width: 14),

              const Text(
                "WaitWise",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: .bold,
                  color: Colors.black,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}