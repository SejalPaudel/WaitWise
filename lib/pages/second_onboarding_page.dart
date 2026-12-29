import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/login_page.dart';
import 'package:wait_wise/pages/third_onboarding_page.dart';
import 'package:wait_wise/widgets/onboarding_widget.dart';

class SecondOnboardingPage extends StatelessWidget {
  const SecondOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingWidget(
        image: "assets/images/skip_queue.png",
        title: "Skip the waiting room",
        description:
            "Join the queue before you arrive.\n"
            "See your place without standing in queue",
        currentPage: 1,
        onNext: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ThirdOnboardingPage()),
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
