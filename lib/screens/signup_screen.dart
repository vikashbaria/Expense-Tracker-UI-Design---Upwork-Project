import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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

                // ACCESSIBILITY WRAPPER
                child: FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ICON
                      Semantics(
                        label: "Signup screen icon",
                        child: Icon(
                          Icons.person_add_alt_1,
                          size: 60,
                          color: Colors.red,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // TITLE
                      Semantics(
                        header: true,
                        child: Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Semantics(
                        label: "Signup description",
                        child: Text(
                          "Sign up to start managing expenses",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black54, // better contrast
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // FULL NAME
                      Semantics(
                        label: "Enter full name",
                        textField: true,
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Full Name",
                            prefixIcon: const Icon(Icons.person),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // EMAIL
                      Semantics(
                        label: "Enter email address",
                        textField: true,
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Email",
                            prefixIcon: const Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // PASSWORD
                      Semantics(
                        label: "Enter password",
                        textField: true,
                        child: TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // SIGNUP BUTTON
                      Semantics(
                        label: "Create account button",
                        button: true,
                        child: SizedBox(
                          height: 50,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Create Account"),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      //  LOGIN BUTTON
                      Semantics(
                        label: "Go to login screen",
                        button: true,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Already have an account? Login"),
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
