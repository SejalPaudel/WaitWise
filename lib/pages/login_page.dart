import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/customer_dashboard_page.dart';
import 'package:wait_wise/pages/registration_page.dart';
import 'package:wait_wise/utils/my_snackbar.dart';
import 'package:wait_wise/widgets/button_widget.dart';
import 'package:wait_wise/widgets/field_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _globalKey = GlobalKey<FormState>();
  bool isObscure = true; //for password visibility

  void login() {
    if (!_globalKey.currentState!.validate()) {
      MySnackbar.showError(context, "Please check your email and password");
      return;
    }

    MySnackbar.showSuccess(context, "Login Successful");

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CustomerDashboardPage()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF173B46);

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(horizontal: 28, vertical: 40),
            child: Form(
              key: _globalKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: const .all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: const Color(0xFFE7EEEB)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0C173B46),
                            blurRadius: 20,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Login Here",
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: .bold,
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: 8),

                          Text(
                            "Welcome Back!! You've been missed.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: .bold,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 45),

                  //email
                  Text(
                    "Email",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: .bold,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 10),

                  FieldWidget(
                    controller: emailController,
                    labelText: "Enter your email",
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email";
                      }
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(value.trim())) {
                        return "Please enter a valid email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30),

                  //password
                  Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: .bold,
                      color: textColor,
                    ),
                  ),

                  SizedBox(height: 10),

                  FieldWidget(
                    controller: passwordController,
                    labelText: "Enter your password",
                    isObscure: isObscure,
                    suffixIcon: isObscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                    onSuffixPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                    prefixIcon: Icons.lock_outline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),

                  //forgot password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: .bold,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  //login button
                  ButtonWidget(text: "Login", onPressed: login),

                  SizedBox(height: 15),

                  //sign up
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(fontSize: 13, color: Colors.black),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegistrationPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign Up?",
                          style: TextStyle(fontSize: 13, color: textColor),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  Center(
                    child: Icon(
                      Icons.fingerprint,
                      size: 65,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
