import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/login_page.dart';
import 'package:wait_wise/pages/second_onboarding_page.dart';
import 'package:wait_wise/widgets/onboarding_widget.dart';

class FirstOnboardingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingWidget(
        image: "assets/images/first_onboard.png",
        title: "Find your next favorite",
        description:
            "Discover nearby salons and services.\n"
            "Find the right place, all in one app.",
        currentPage: 0,
        onNext: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SecondOnboardingPage(),
            ),
          );
        },
        onSkip: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        },
      ),
    );
  }
}
