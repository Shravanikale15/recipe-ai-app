import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword =
  TextEditingController();

  final auth = AuthService();

  bool loading = false;

  /// 🔐 SIGNUP
  Future<void> signup() async {

    if (email.text.trim().isEmpty ||
        password.text.trim().isEmpty ||
        confirmPassword.text.trim().isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    if (!email.text.contains("@")) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Enter valid email"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    if (password.text.length < 6) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              "Password must be at least 6 characters"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    if (password.text !=
        confirmPassword.text) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Passwords do not match"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    setState(() => loading = true);

    try {

      final user = await auth.signUp(
        email.text.trim(),
        password.text.trim(),
      );

      setState(() => loading = false);

      if (user != null) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
                "Account created successfully 🎉"),

            backgroundColor: Colors.green,
          ),
        );

        Future.delayed(
          const Duration(seconds: 1),
              () {
            Navigator.pop(context);
          },
        );
      }

    } catch (e) {

      setState(() => loading = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString()
                .replaceAll("Exception: ", ""),
          ),

          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(24),

          child: Column(
            children: [

              /// ICON
              Container(
                padding:
                const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color:
                  Colors.green.withOpacity(0.1),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.person_add,
                  size: 60,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Create Account ✨",

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Start your cooking journey",

                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 36),

              Container(
                padding:
                const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.06),

                      blurRadius: 14,
                      offset:
                      const Offset(0, 6),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    /// EMAIL
                    TextField(
                      controller: email,

                      decoration: InputDecoration(
                        labelText: "Email",

                        prefixIcon:
                        const Icon(Icons.email),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// PASSWORD
                    TextField(
                      controller: password,
                      obscureText: true,

                      decoration: InputDecoration(
                        labelText: "Password",

                        prefixIcon:
                        const Icon(Icons.lock),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// CONFIRM PASSWORD
                    TextField(
                      controller:
                      confirmPassword,

                      obscureText: true,

                      decoration: InputDecoration(
                        labelText:
                        "Confirm Password",

                        prefixIcon:
                        const Icon(Icons.lock),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    /// BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        onPressed:
                        loading ? null : signup,

                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.green,

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                18),
                          ),
                        ),

                        child: loading

                            ? const CircularProgressIndicator(
                          color: Colors.white,
                        )

                            : const Text(
                          "Create Account",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}