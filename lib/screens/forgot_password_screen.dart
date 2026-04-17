import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: SingleChildScrollView(
              child: Container(
                width: constraints.maxWidth > 600 ? 420 : size.width * 0.9,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 12),
                  ],
                ),

                // ACCESSIBILITY GROUP
                child: FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ICON
                      Semantics(
                        label: "Password reset icon",
                        child: Icon(
                          Icons.lock_reset,
                          size: 60,
                          color: Colors.red,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // TITLE
                      Semantics(
                        header: true,
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // DESCRIPTION
                      Semantics(
                        label: "Instructions to reset password via email",
                        child: Text(
                          "Enter your email and we’ll send you a reset link",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black54, // better contrast
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // EMAIL FIELD
                      Semantics(
                        label: "Enter your email address",
                        textField: true,
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Email Address",
                            prefixIcon: const Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // RESET BUTTON
                      Semantics(
                        label: "Send password reset link",
                        button: true,
                        child: SizedBox(
                          height: 50, // touch friendly
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Send Reset Link"),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // BACK BUTTON
                      Semantics(
                        label: "Go back to login screen",
                        button: true,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Back to Login"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
