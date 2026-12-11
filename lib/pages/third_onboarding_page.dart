import 'package:material_ui/material_ui.dart';

class ThirdOnboardingPage extends StatelessWidget {
  const ThirdOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(22),
          child: Column(
            children: [
              //first row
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
                        fontWeight: .bold,
                        fontSize: 16,
                        color: Colors.black
                    ),
                  ),
                  Spacer(),

                  TextButton(
                    onPressed: () {
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 50),

              Image.asset(
                "assets/images/relax_wait.png",
                width: 250,
                height: 250,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 100),

              Text(
                "Make time for you",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: .bold,
                    color: Colors.black
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Carry on with your day.\n"
                    "We'll let you know when it's your turn",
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
                        shape: BoxShape.circle,
                        color: Colors.grey
                    ),
                  ),
                  SizedBox(width:5),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey
                    ),
                  ),
                  SizedBox(width:5),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue
                    ),
                  ),
                  SizedBox(width:5),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                          )
                      ),
                      onPressed: (){
                      },
                      child: Text(
                        "Back",
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: .bold
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  SizedBox(
                    height: 48,
                    width: 290,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                          )
                      ),
                      onPressed: (){
                      },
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

            ],
          ),
        ),
      ),
    );
  }
}
