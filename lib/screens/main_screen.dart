import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'transaction_screen.dart';
import 'add_expense_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final screens = const [
    HomeScreen(),
    TransactionScreen(),
    AddExpenseScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),

      //  ACCESSIBLE BOTTOM NAVIGATION BAR
      bottomNavigationBar: Semantics(
        label: "Main navigation bar",
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,

          // better tap feedback
          showUnselectedLabels: true,

          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          items: [
            BottomNavigationBarItem(
              icon: Semantics(
                label: "Go to Home screen",
                child: Icon(Icons.home),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Semantics(
                label: "View Transactions screen",
                child: Icon(Icons.list),
              ),
              label: "Transactions",
            ),
            BottomNavigationBarItem(
              icon: Semantics(
                label: "Add new expense or income",
                child: Icon(Icons.add_circle),
              ),
              label: "Add",
            ),
            BottomNavigationBarItem(
              icon: Semantics(
                label: "Open Profile screen",
                child: Icon(Icons.person),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
