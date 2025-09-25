import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/CCS_page.dart';
import 'pages/EDUC_page.dart';
import 'pages/BA_page.dart';
import 'pages/ACC_page.dart';

class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 2;
  final PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          CCSPage(),
          EDUCPage(),
          HomePage(),
          BAPage(),
          ACCPage(),
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        elevation: 8.5,
        backgroundColor: Colors.redAccent,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'CCS'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'EDUC'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'BA'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'JCC'),

        ],
      ),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
