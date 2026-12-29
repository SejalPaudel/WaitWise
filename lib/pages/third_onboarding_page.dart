import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/login_page.dart';
import 'package:wait_wise/widgets/onboarding_widget.dart';

class ThirdOnboardingPage extends StatelessWidget {
  const ThirdOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingWidget(
        image: "assets/images/relax_wait.png",
        title: "Make time for you",
        description:
            "Carry on with your day.\n"
            "We'll let you know when it's your turn",
        currentPage: 2,
        onNext: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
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
