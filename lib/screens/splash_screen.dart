import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Semantics(
            label: "Expense Tracker app loading screen",
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 🔴 ICON
                  Semantics(
                    label: "App logo wallet icon",
                    child: Icon(
                      Icons.account_balance_wallet,
                      size: constraints.maxWidth * 0.25,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔴 TITLE
                  Semantics(
                    header: true,
                    child: Text(
                      "Expense Tracker",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // DESCRIPTION
                  Semantics(
                    label: "App description",
                    child: Text(
                      "Manage your expenses smartly",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // LOADING INDICATOR (ACCESSIBILITY SUPPORT)
                  Semantics(
                    label: "Loading application",
                    child: CircularProgressIndicator(color: Colors.red),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
