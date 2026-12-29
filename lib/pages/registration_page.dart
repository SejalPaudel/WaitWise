import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/pages/login_page.dart';
import 'package:wait_wise/utils/my_snackbar.dart';
import 'package:wait_wise/widgets/button_widget.dart';
import 'package:wait_wise/widgets/field_widget.dart';

class RegistrationPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final _globalKey = GlobalKey<FormState>();

  String selectedRole = "Customer";
  final _gap = SizedBox(height: 8);

  bool isObscure = true;
  bool isConfirmObscure = true;
  void register() {
    if (!_globalKey.currentState!.validate()) {
      MySnackbar.showError(context, "Please complete all required fields");
      return;
    }

    MySnackbar.showSuccess(context, "Account created successfully");

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
            padding: .symmetric(horizontal: 20, vertical: 30),
            child: Form(
              key: _globalKey,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: .bold,
                          color: textColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 18),

                    //selection
                    Container(
                      height: 38,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedRole = "Customer";
                                });
                              },

                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedRole == "Customer"
                                      ? Colors.grey[300]
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),

                                child: Text(
                                  "Customer",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: .bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedRole = "Owner";
                                });
                              },

                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selectedRole == "Owner"
                                      ? Colors.grey[300]
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                ),

                                child: Text(
                                  "Owner",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: .bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 45),

                    //fields
                    Text(
                      "Full Name",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: .bold,
                        color: textColor,
                      ),
                    ),
                    _gap,
                    FieldWidget(
                      controller: nameController,
                      labelText: "Enter your full name",
                      prefixIcon: Icons.account_circle_outlined,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your full name";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: .bold,
                        color: textColor,
                      ),
                    ),
                    _gap,

                    FieldWidget(
                      controller: emailController,
                      labelText: "Enter your email",
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        if (!value.contains('@') || !value.contains('.')) {
                          return "Please enter a valid email";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 20),
                    Text(
                      "Phone Number",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: .bold,
                        color: textColor,
                      ),
                    ),
                    _gap,

                    FieldWidget(
                      controller: phoneController,
                      labelText: "Enter your phone number",
                      prefixIcon: Icons.phone_android_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your phone number";
                        }
                        if (!RegExp(r'^[0-9]{7,15}$').hasMatch(value.trim())) {
                          return "Please enter a valid phone number";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 20),
                    Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: .bold,
                        color: textColor,
                      ),
                    ),
                    _gap,
                    FieldWidget(
                      controller: passwordController,
                      labelText: "Enter your password",
                      prefixIcon: Icons.lock_outline,
                      isObscure: isObscure,
                      suffixIcon: isObscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onSuffixPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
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
                    SizedBox(height: 20),

                    Text(
                      "Confirm Password",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: .bold,
                        color: textColor,
                      ),
                    ),
                    _gap,
                    FieldWidget(
                      controller: confirmPasswordController,
                      labelText: "Confirm your password",
                      prefixIcon: Icons.lock_outline,
                      isObscure: isConfirmObscure,
                      suffixIcon: isConfirmObscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onSuffixPressed: () {
                        setState(() {
                          isConfirmObscure = !isConfirmObscure;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please confirm your password";
                        }
                        if (value != passwordController.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 55),

                    //button
                    ButtonWidget(text: "Register", onPressed: register),
                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: TextStyle(fontSize: 13, color: Colors.black),
                        ),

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
                            "Login",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: .bold,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
