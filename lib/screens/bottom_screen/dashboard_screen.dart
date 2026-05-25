import 'package:flutter/material.dart';
import 'arithmetic_screen.dart';
import 'simple_interest_screen.dart';
import 'armstrong_screen.dart';
import 'palindrome_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  int _currentIndex = 0;

  final List<Widget> _screens = const [

    ArithmeticScreen(),

    SimpleInterestScreen(),

    ArmstrongScreen(),

    PalindromeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

     
      appBar: AppBar(
        title: const Text(
          'Dashboard',
        ),

        centerTitle: true,

        backgroundColor: Colors.blue,

        foregroundColor: Colors.white,
      ),

      
      body: _screens[_currentIndex],


      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _currentIndex,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        /// BLUE BACKGROUND
        backgroundColor: Colors.blue,

        /// SELECTED ITEM COLOR
        selectedItemColor: Colors.white,

        /// UNSELECTED ITEM COLOR
        unselectedItemColor: Colors.white70,

        /// ICON SIZE
        iconSize: 28,

        /// LABEL STYLE
        selectedFontSize: 13,
        unselectedFontSize: 12,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'SimpleInterest',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.numbers),
            label: 'Armstrong',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Palindrome',
          ),
        ],
      ),
    );
  }
}