import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF11796F);
    const textColor = Color(0xFF173B46);

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(
              horizontal: 28,
              vertical: 55
            ),
            child: Form(
              key: _globalKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Login Here",
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: .bold,
                            color: textColor
                          ),
                        ),
                        SizedBox(height: 8),

                        Text(
                          "Welcome Back!! You've been missed.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: .bold,
                            color: textColor
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 65),

                  //email
                  Text(
                    "Email",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: .bold,
                      color: textColor
                    ),
                  ),
                  SizedBox(height: 10),

                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                    ),
                  )

                ],
              ),
            ),
          ),
        ),
      ),


    );
  }
}