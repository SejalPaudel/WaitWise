import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/first_onboarding_page.dart';

class SplashScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
      super.initState();

      Future.delayed(Duration(seconds: 3), (){
        if(!mounted) return;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const FirstOnboardingPage(),
          ),
        );
      });
  }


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