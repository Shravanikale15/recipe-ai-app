import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final email = TextEditingController();
  final password = TextEditingController();

  final auth = AuthService();

  bool loading = false;

  /// 🔐 LOGIN FUNCTION
  Future<void> login() async {

    /// EMPTY CHECK
    if (email.text.trim().isEmpty ||
        password.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
          Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    /// EMAIL VALIDATION
    if (!email.text.contains("@")) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
          Text("Enter valid email"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    setState(() => loading = true);

    try {

      final user = await auth.login(
        email.text.trim(),
        password.text.trim(),
      );

      if (!mounted) return;

      setState(() => loading = false);

      /// SUCCESS LOGIN
      if (user != null) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Login successful 🎉"),
            backgroundColor: Colors.green,
          ),
        );

        Future.delayed(
          const Duration(milliseconds: 700),
              () {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const HomeScreen(),
              ),
            );
          },
        );
      }

    } catch (e) {

      setState(() => loading = false);

      /// WRONG PASSWORD / LOGIN ERROR
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceAll(
                "Exception: ", ""),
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

      body: SafeArea(
        child: Center(

          child: SingleChildScrollView(
            padding:
            const EdgeInsets.all(24),

            child: Column(
              children: [

                /// 🍳 ICON
                Container(
                  padding:
                  const EdgeInsets.all(22),

                  decoration: BoxDecoration(
                    color:
                    Colors.green.withOpacity(0.1),

                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.restaurant_menu,
                    size: 60,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 24),

                /// TITLE
                const Text(
                  "Welcome",

                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Login to continue cooking",

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 36),

                /// CARD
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

                      const SizedBox(height: 26),

                      /// LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed:
                          loading ? null : login,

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
                            "Login",
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// SIGNUP BUTTON FIXED ✅
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment:
                        WrapCrossAlignment.center,

                        children: [

                          const Text(
                            "Don't have an account? ",
                            style:
                            TextStyle(fontSize: 15),
                          ),

                          TextButton(
                            onPressed: () {

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                  const SignupScreen(),
                                ),
                              );
                            },

                            child: const Text(
                              "Create Account",

                              style: TextStyle(
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}