import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/login_page.dart';
import 'package:wait_wise/pages/second_onboarding_page.dart';

class FirstOnboardingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: .all(22),
          child: Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    "assets/images/waitwise_logo.png",
                    width: 50,
                    height: 50,
                  ),
                  SizedBox(width: 8),

                  Text(
                    "WaitWise",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: .bold,
                      color: Colors.black
                    ),
                  ),
                  Spacer(),

                  //Skip Button
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              //middle row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/first_onboard.png",
                    width: 300,
                    height: 300,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
              SizedBox(height: 100),

              Text(
                "Find your next favorite",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: .bold,
                  color: Colors.black
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Discover nearby salons and services.\n"
                    "Find the right place, all in one app",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blueGrey,
                  height: 1.5
                ),
              ),

              Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle
                    ),
                  ),
                  SizedBox(width: 5),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle
                    ),
                  ),
                  SizedBox(width: 5),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),


              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SecondOnboardingPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    )
                  ),
                  child: Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .bold
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}