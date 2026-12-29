import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/widgets/button_widget.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.currentPage,
    required this.onNext,
    required this.onSkip,
    this.nextButtonText = "Next",
  });

  final String image;
  final String title;
  final String description;
  final int currentPage;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final String nextButtonText;

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    return SafeArea(
      child: Padding(
        padding: const .all(22),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(
                  "assets/images/waitwise_logo.png",
                  width: 50,
                  height: 50,
                ),

                const SizedBox(width: 8),

                const Text(
                  "WaitWise",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const Spacer(),

                TextButton(
                  onPressed: onSkip,
                  child: const Text(
                    "Skip",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            //image
            Expanded(
              flex: 5,
              child: Image.asset(image, width: 300, fit: BoxFit.contain),
            ),

            const SizedBox(height: 25),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.blueGrey,
                height: 1.5,
              ),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                ((index) => Padding(
                  padding: const .symmetric(horizontal: 3),
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == currentPage ? primaryColor : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                )),
              ),
            ),

            const SizedBox(height: 10),

            ButtonWidget(text: nextButtonText, onPressed: onNext),
          ],
        ),
      ),
    );
  }
}
