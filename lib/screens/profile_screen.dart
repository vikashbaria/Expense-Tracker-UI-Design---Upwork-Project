import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FocusTraversalGroup(
        policy: OrderedTraversalPolicy(),
        child: Column(
          children: [
            //  HEADER SECTION
            Semantics(
              label: "User profile header section",
              child: Container(
                height: 250,
                width: double.infinity,
                color: Colors.red,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Semantics(
                      label: "User profile picture",
                      child: Hero(
                        tag: "balance",
                        child: CircleAvatar(radius: 40),
                      ),
                    ),

                    SizedBox(height: 10),

                    Semantics(
                      header: true,
                      child: Text(
                        "Vikash Baria",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 5),

                    Semantics(
                      label: "User account type",
                      child: Text(
                        "Premium User",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            //  EMAIL
            Semantics(
              label: "User email address",
              child: const ListTile(
                leading: Icon(Icons.email),
                title: Text("vikashbaria4@gmail.com"),
              ),
            ),

            //  SETTINGS
            Semantics(
              label: "Open settings",
              button: true,
              child: const ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
              ),
            ),

            // LOGOUT (IMPORTANT ACTION)
            Semantics(
              label: "Logout from account",
              button: true,
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
